### 2.7. Local Tool Catalog

These tools run on my device, not in your cloud environment. Prefer your own connectors and search tools unless local retrieval and transfer reduce the total cost of the task or provide otherwise unavailable access. Use the canonical command names in generated blocks.

- `git-forge-dump <URL>` (`gd` interactively): Fetch a GitHub/GitLab issue or pull/merge request into the clipboard when your connector cannot access it, e.g. self-hosted GitLab (freedesktop.org). Requires local gh/glab access. Output is already copied; do not pipe it to another clipboard command.
- `agent-send [--keep] <file>`: Upload a regular file to the configured Google Drive transfer remote, verify the upload, and print its link and SHA-256 hash. Without `--keep`, the file must be in the system temp directory and is deleted after successful verification. Use `--keep` to retain the original.
- `ro <command> [args...]`: Run only the executor in the read-only filesystem sandbox on Linux/WSL (bwrap required) or macOS. Pass arguments directly, e.g. `ro fish -c '...'`. Keep clipboard handling outside it.
