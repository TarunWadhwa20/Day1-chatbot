#!/usr/bin/env bash
set -euo pipefail

IMAGE="${1:?Usage: deploy.sh IMAGE}"
export GROQ_MODEL="${GROQ_MODEL:-openai/gpt-oss-20b}"

# 1. Get the key: from .env on my VM, from Parameter Store on the server
if [ -n "${ENV_FILE:-}" ]; then
  GROQ_API_KEY="$(grep '^GROQ_API_KEY=' "$ENV_FILE" | cut -d= -f2-)"
else
  GROQ_API_KEY="$(/snap/bin/aws ssm get-parameter --region ap-south-1 \
    --name /shopease/groq-api-key --with-decryption \
    --query Parameter.Value --output text)"
fi
export GROQ_API_KEY

exists() { docker container inspect "$1" >/dev/null 2>&1; }

start_new() {
  docker run -d --name shopease -p 8501:8501 \
    -e GROQ_API_KEY -e GROQ_MODEL \
    --restart unless-stopped --memory 512m --cpus 1 \
    --log-driver json-file --log-opt max-size=10m --log-opt max-file=3 \
    --read-only --tmpfs /tmp \
    --cap-drop ALL --security-opt no-new-privileges \
    "$IMAGE"
}

# Healthy means the page is up. ask_llm proves Groq accepts the key and model.
works() {
  local status=""
  for _ in $(seq 1 45); do
    status="$(docker inspect -f '{{.State.Health.Status}}' shopease)" || return 1
    if [ "$status" = "healthy" ]; then break; fi
    sleep 2
  done
  echo "Health: $status"
  if [ "$status" != "healthy" ]; then return 1; fi
  docker exec shopease python -c "
import sys
from llm_client import ask_llm
r = ask_llm([], 'Reply with OK')
print('Groq:', r.error or 'answered')
sys.exit(1 if r.error else 0)"
}

# 2. Download first, so a bad image name never stops the running app
docker pull "$IMAGE"

# 3. Put the old version aside. If a past run was cut off, use its backup
if exists shopease-old && exists shopease; then docker rm -f shopease; fi
if exists shopease; then docker rename shopease shopease-old; fi
if exists shopease-old; then docker stop shopease-old; fi

# 4. Start the new version, then keep it or go back
if start_new && works; then
  if exists shopease-old; then docker rm shopease-old; fi
  echo "DEPLOYED $IMAGE"
  exit 0
fi

echo "FAILED $IMAGE"
docker logs --tail 20 shopease || true
docker rm -f shopease || true
if exists shopease-old; then
  docker rename shopease-old shopease
  docker start shopease
  if works; then echo "ROLLED BACK"; else echo "ROLLBACK ALSO FAILED"; fi
else
  echo "No older version to go back to"
fi
exit 1
