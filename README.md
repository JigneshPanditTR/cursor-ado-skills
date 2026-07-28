# Cursor ADO Skills — PR Generator & Summarize

Personal Cursor AI skills for **Azure DevOps + GitHub** workflows:

| Skill | Command | Purpose |
|-------|---------|---------|
| **PR Generator** | `/pr-generator` | Branch, commit, push, GitHub PR, ADO linkage, labels, ADO discussion comment |
| **Summarize** | `/summarize` | Fetch ADO work items + linked PRs → first-person issue/resolution paragraphs |

Built for daily use with **Cursor**, **Model Context Protocol (MCP)**, **GitHub CLI (`gh`)**, and **Azure DevOps**.

---

## Repository structure

```
.cursor/
  commands/
    pr-generator.md      # /pr-generator slash command entrypoint
    summarize.md         # /summarize slash command entrypoint
  rules/
    pr-generator.mdc     # Full PR workflow rule (branch, commit, PR, ADO comment)
    summary_skill.mdc    # ADO work summary rule (issue + resolution paragraphs)
examples/
  mcp.json.example       # MCP server config template (GitHub + Azure DevOps)
config/
  project.example.json   # Project-specific defaults (branch, repo, excluded paths)
```

---

## Quick setup

### 1. Copy into your project

Copy the `.cursor/` folder into your project root (merge with existing `.cursor/` if present):

```bash
# From this repo clone
cp -r .cursor /path/to/your-project/.cursor
```

On Windows (PowerShell):

```powershell
Copy-Item -Recurse -Force .cursor D:\path\to\your-project\.cursor
```

### 2. Configure MCP servers

Copy `examples/mcp.json.example` to your project `.cursor/mcp.json` and set environment variables:

| Variable | Purpose |
|----------|---------|
| `GITHUB_PERSONAL_ACCESS_TOKEN` | GitHub MCP — repo, PR, issues |
| `AZURE_DEVOPS_TOKEN` | Azure DevOps MCP — work items, comments, links |
| `AZURE_DEVOPS_ORG_URL` | e.g. `https://dev.azure.com/your-org` or `https://your-org.visualstudio.com` |
| `AZURE_DEVOPS_PROJECT` | Azure DevOps project name |

**Do not commit tokens.** Use environment variables or Cursor's secret storage.

### 3. Customize project defaults

Copy `config/project.example.json` to `config/project.json` in your project and edit:

- `defaultTargetBranch` — base branch for new PRs
- `githubOwner` / `githubRepo` — for `gh pr view` and PR links
- `adoWorkItemUrlTemplate` — ADO link in PR body
- `excludedCommitPaths` — paths never staged by `/pr-generator`

Update references in `pr-generator.mdc` if your team uses different branch naming or excluded paths.

### 4. Use in Cursor

- **`/pr-generator 123456`** — create PR for ADO work item 123456
- **`/pr-generator 123456 develop`** — create PR with `develop` as base branch
- **`/pr-generator PR#2518`** — update existing PR #2518
- **`/summarize 908302`** — summarize one ADO ticket
- **`/summarize AB#908302, AB#921308`** — summarize multiple tickets

---

## Requirements

- [Cursor](https://cursor.com) with Agent mode
- [GitHub CLI](https://cli.github.com/) (`gh auth login`)
- Azure DevOps PAT with Work Items (read/write) scope
- MCP servers: `@modelcontextprotocol/server-github`, `cursor-azure-devops-mcp`

---

## What each skill does

### `/pr-generator`

End-to-end PR workflow:

1. Fetch ADO work item title
2. Create/checkout branch `AB#<id>` from target branch
3. Stage, commit (auto-generated message + `Co-Authored-By: Cursor`)
4. Push and open/update GitHub PR (`AI Generated` label)
5. Post HTML discussion comment on ADO work item with summary, file changes, PR link

### `/summarize`

ADO work summary for self-evaluations and status notes:

1. Fetch ADO work item, comments, linked GitHub PR
2. Output first-person paragraph: **what broke → root cause → how you fixed it**
3. Format: `AB#<id> - <title>: <summary>`

---

## Author

**Jignesh Pandya** — [jigneshpandyadev](https://github.com/jigneshpandyadev)

## License

MIT — use and adapt freely; customize `pr-generator.mdc` excluded paths and default branch for your team.
