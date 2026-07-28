# Publish to GitHub (personal account)

Your `gh` CLI is currently logged in as **JigneshPanditTR**. To publish this repo to **jigneshpandyadev**, follow one of the options below.

## Option A — Add personal account to gh (recommended)

```powershell
# 1. Log in to your personal GitHub account (browser flow)
gh auth login

# 2. Switch to personal account
gh auth switch -u jigneshpandyadev

# 3. Create repo and push (from this folder)
cd D:\Project\Branch\cursor-ado-skills
gh repo create cursor-ado-skills --public --description "Cursor AI skills: PR generator and ADO summarize workflows with MCP" --source=. --remote=origin --push
```

## Option B — Create repo on GitHub.com, then push

1. Open https://github.com/new while logged in as **jigneshpandyadev**
2. Repository name: `cursor-ado-skills`
3. Visibility: **Public**
4. Do **not** initialize with README (this repo already has one)
5. Run:

```powershell
cd D:\Project\Branch\cursor-ado-skills
git remote add origin https://github.com/jigneshpandyadev/cursor-ado-skills.git
git push -u origin main
```

## Option C — Use a Personal Access Token (PAT)

If you have a PAT for **jigneshpandyadev**:

```powershell
cd D:\Project\Branch\cursor-ado-skills
git remote add origin https://github.com/jigneshpandyadev/cursor-ado-skills.git
git push -u origin main
# When prompted: username = jigneshpandyadev, password = your PAT
```

## After publishing

Repo URL will be:

**https://github.com/jigneshpandyadev/cursor-ado-skills**

Use in other projects:

```powershell
git clone https://github.com/jigneshpandyadev/cursor-ado-skills.git
Copy-Item -Recurse -Force cursor-ado-skills\.cursor D:\your-project\.cursor
```
