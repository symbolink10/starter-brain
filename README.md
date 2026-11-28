# Starter brain

A small folder that is at once an Obsidian vault and a Claude Code project. You open it, type `setup`, and Claude interviews you: what to call you, what you want help with, how you like to work. It writes what it learns into its own memory and from then on remembers you across sessions, keeps notes and plans here, and turns corrections that repeat into its own rules.

It starts with almost no rules on purpose. It grows from its own mistakes and from what you tell it.

## Install (Windows)

Open PowerShell and run:

```powershell
winget install Git.Git
winget install Anthropic.ClaudeCode
winget install Obsidian.Obsidian
```

Close and reopen PowerShell, then sign in to Claude Code once by running `claude`.

## First run

1. Clone this repo into a folder of your choice and go into it: `git clone <repo-url> my-brain`, then `cd my-brain`.
2. Obsidian: "Open folder as vault" and pick that folder.
3. In the same folder run `claude`. The repo ships one start hook (`_system/hooks/session-start.ps1`): it only reads two memory files, the last session card and the open topics, and prints them for Claude. Claude Code will ask you to trust the folder and its hook; say yes.
4. Type `setup`. Answer one question at a time; you can stop anytime and continue in the next session.

## Every session

- The start hook shows Claude your last session and open topics, so you can just carry on.
- End with `/close`: Claude writes a short session card, updates the open topics and commits the vault locally.
- When Claude does something wrong, say so; it applies the fix at once. Say "always" or "from now on" (or correct the same thing twice) and it writes a rule in `70-Memory/Rules.md`.

## What is where

`MAP.md` lists the folders. Your notes and projects are plain Markdown files, readable in Obsidian. `40-Knowledge/lessons.md` holds optional advice from an older brain; nothing there binds yours.

## Back up to your own private repo

This folder came from someone else's repo. Make the backup yours:

```powershell
git remote remove origin
```

Then create an empty **private** repository on GitHub (no README), and run:

```powershell
git remote add origin https://github.com/<you>/<repo>.git
git push -u origin main
```

Claude never pushes on its own; it asks you first every time.
