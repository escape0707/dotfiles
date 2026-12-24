### 2.7. Local Tool Catalog

Tools on my device, not your cloud. Prefer native search/connectors unless these provide missing access or lower total effort. Use canonical names in generated commands.

- `git-forge-dump <URL>` (`gd` interactively): Copy GitHub/GitLab issue or PR/MR to clipboard when inaccessible via connector (e.g. self-hosted GitLab at freedesktop.org). Requires local gh/glab access; already copies output, do not pipe to another clipboard command.
- `agent-send [--keep] <file>`: Upload regular file to configured Google Drive transfer remote, verify, print link and SHA-256. Default requires system-temp file and deletes it after successful verification; --keep retains original.
- `ro <command> [args...]`: Read-only filesystem sandbox on Linux/WSL (requires bwrap) or macOS. Wrap executor only, pass args directly (e.g. `ro fish -c '...'`); keep clipboard handling outside the sandbox.
