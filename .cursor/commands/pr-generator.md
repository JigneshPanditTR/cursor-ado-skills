# PR generator

Execute the **PR generator workflow** end to end: branch, commit, push, GitHub PR, ADO linkage, labels, and PR body. Follow every step, constraint, and table in the project rule:

`.cursor/rules/pr-generator.mdc`

If any detail conflicts, **that rule file wins**. Use `git`, `gh`, and configured GitHub / Azure DevOps MCP tools as appropriate.

## Parse user input (arguments after this command)

**Update an existing PR** — exactly one token matching `PR#<digits>` or `pr#<digits>` (case insensitive). No second argument.

**Create a new PR** — one or two tokens:

1. `workItemId`: numeric Azure Boards id, or `000000` / `0000` for a manual PR title (then ask the user for **workItemTitle** per the rule).
2. Optional `targetBranch`: any branch name (e.g. `main`, `develop`). If omitted, use the default from `config/project.json` or **`pr-generator.mdc`**.

Examples: `123456`, `123456 main`, `PR#2518`.

If the user gave no arguments, print short **usage** (create vs update) and ask for the missing pieces.

## Non-negotiables from the rule

- Commit and PR title format `AB#<ticket> : <title>`; ask for ticket before commit when unknown; use `AB#0000` if none.
- PR label **`AI Generated`**; description footer **Generated with Cursor** link as specified.
- Auto-generated commit body from the diff (first line + bullets + `Co-Authored-By: Cursor <noreply@cursor.com>`).
- **Never** stage or commit paths listed under **Files excluded from commits** in that rule (offer "all except excluded" staging).
- Final reply: branch, commit hash, push result, PR URL, ADO link when applicable, what was staged, committed file list.

Begin now using the user's arguments from this message.
