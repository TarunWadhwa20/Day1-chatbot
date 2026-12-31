# Risk register

| Finding | Severity | Decision | Reason | Owner | Review date |
|---|---|---|---|---|---|
| CVE-2026-137940 (Pillow) | Medium | Accept for now | No fix listed. The app doesn't process images | Tarun Wadhwa | 8 Jan 2027 |
| Made-up Groq token in Git history | Low | Accept | Random test value, never a real key. Merged while `checks` wasn't required; now fixed | Tarun Wadhwa | 8 Jan 2027 |
| util-linux: CVE-2026-76642, 78408, 78409, 78410 | High | Accept for now | No Debian fix. Affects mount and nsenter; the app uses neither and runs as non-root | Tarun Wadhwa | 8 Jan 2027 |
| SQLite: CVE-2026-119373, 119374, 119379, 119586, 154739, 154740, 159452 | High | Accept for now | No Debian fix. Needs crafted databases or SQL; the app code doesn't use SQLite | Tarun Wadhwa | 8 Jan 2027 |
| glibc: CVE-2026-146838 | High | Accept for now | No Debian fix. Only affects two rare character sets | Tarun Wadhwa | 8 Jan 2027 |
| ncurses: CVE-2025-69720 | High | Accept for now | No Debian fix. Affects the infocmp tool, which the app doesn't run | Tarun Wadhwa | 8 Jan 2027 |
| dpkg: CVE-2026-91094 | High | Accept for now | No Debian fix. Needs unpacking a crafted source package | Tarun Wadhwa | 8 Jan 2027 |
| acl: CVE-2026-54369 | High | Accept for now | No Debian fix. Needs a local attacker and a privileged process | Tarun Wadhwa | 8 Jan 2027 |
| systemd: CVE-2026-16742 | High | Accept for now | No Debian fix. Affects systemd-homed, which the container doesn't run | Tarun Wadhwa | 8 Jan 2027 |
| perl: CVE-2026-9538 | High | Accept for now | No Debian fix. Needs Perl to read a crafted tar file | Tarun Wadhwa | 8 Jan 2027 |
