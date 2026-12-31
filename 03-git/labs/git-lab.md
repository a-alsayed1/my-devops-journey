# Lab: Git practice

I made a separate practice repo and worked through the main things Git is used for on a team.

## 1. Fixing a merge conflict

I changed the same file on `main` and on a branch called `feature-1`, then merged them. Git couldn't tell which version to keep, so I edited the file myself and committed the result.

```bash
git checkout -b feature-1
git checkout main
git merge feature-1
git add app.txt
git commit
```

## 2. Opening a pull request

I added a page on its own branch, pushed the branch to GitHub, opened a pull request and merged it. Then I pulled the change back to my laptop.

```bash
git checkout -b feature/add-about-page
git push -u origin feature/add-about-page
git checkout main
git pull
```

## 3. Squashing commits

I made three small commits, then combined them into one so the history was easier to read.

```bash
git rebase -i HEAD~3
```

## 4. Cherry-picking

A branch had unfinished work and one fix that `main` needed. I copied only the fix across.

```bash
git checkout main
git cherry-pick <commit id>
```

## 5. Changing the last commit

I'd missed a file, so I added it to the commit I'd just made instead of making a new one.

```bash
git add meta.txt
git commit --amend
```

## 6. Keeping files out of Git

I listed `.env`, `.DS_Store` and `node_modules/` in `.gitignore`, so Git leaves them out.

## 7. Checking files before each commit

I set up `pre-commit`, which runs checks every time I commit. Mine look for private keys, very large files, broken YAML, extra spaces and a missing line at the end of a file.

```yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v5.0.0
    hooks:
      - id: end-of-file-fixer
      - id: trailing-whitespace
      - id: check-yaml
      - id: check-added-large-files
      - id: detect-private-key
```
