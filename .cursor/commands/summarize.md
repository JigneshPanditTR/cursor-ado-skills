# Summarize ADO work

Summarize completed Azure DevOps work items into short self-evaluation paragraphs (issue + resolution). Follow every step, constraint, and output rule in the project rule:

`.cursor/rules/summary_skill.mdc`

If any detail conflicts, **that rule file wins**. Use Azure DevOps MCP and `gh` / GitHub MCP as appropriate.

## Parse user input (arguments after this command)

**One or more ADO work item IDs** — comma, space, or newline separated. Accept numeric ids and optional `AB#` prefix.

Examples:

- `/summarize 918990,921308`
- `/summarize AB#918990, AB#921308`
- `/summarize 918990 921308`

If the user gave no arguments, print short **usage** and ask for at least one work item id.

**Combined mode:** If the user also says *combine into one paragraph*, follow the combined-mode section in the rule; otherwise output **one paragraph per ticket**.

## Non-negotiables from the rule

- Fetch each work item, comments, and linked GitHub PR (when available); batch independent fetches in parallel.
- **Each paragraph must start with** `AB#<id> - <System.Title>:` then the summary text.
- **Tone:** First person (`I traced…`, `I fixed…`).
- **Body:** What was broken → root cause → how you fixed it (3–5 sentences after the lead-in).
- **Do not include** unless the user explicitly asks: PR number/links, reviewer approvals, CI/Snyk/test status, QA sign-off, bullet lists, or tables.
- If one id fails, report `AB#<id> - Unable to fetch: <reason>` and continue with the rest.
- Preserve the **order** the user listed the ids.

## Final reply

Output only the paragraph(s) — no extra preamble unless an id failed or tools were unavailable. Separate multiple paragraphs with a blank line.

Begin now using the user's arguments from this message.
