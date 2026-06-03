# Work Scripts

Shell scripts for daily work tasks (Jira, Tempo, calendar, etc.).

## Setup

1. Copy the config template and fill in your credentials:
   ```
   cp config.template.yml config.yml
   ```
2. Edit `config.yml` with your values (API tokens, URLs, paths).
3. Run the installer to put scripts on your `$PATH`:
   ```
   ./install.sh --step work
   ```

`config.yml` is gitignored — never commit it.

## Scripts

| Script | Description |
|--------|-------------|
| `copy-issue <TICKET> [--comments]` | Fetch a Jira issue and save it as a markdown file; `--comments` also downloads all comments |
