# What blocks a release

| Check | Blocks | Only warns |
|---|---|---|
| Gitleaks | Any secret not in `.gitleaksignore` | - |
| Trivy | High or critical with a fix; high or critical secrets | High or critical with no fix (goes in the risk register) |
| pip-audit | Any finding not accepted in the risk register | - |
| Hadolint | Warnings and errors | Info and style |
| CodeQL | High or critical | Medium and low |

Accepted risks have an owner and a review date. When a fix is released, the image is rebuilt.
