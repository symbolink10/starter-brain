# Starter brain

A small folder that is at once an Obsidian vault and a Claude Code project. You open it, type `setup`, and Claude interviews you: what to call you, what you want help with, how you like to work. It writes what it learns into its own memory and from then on remembers you across sessions, keeps notes and plans here, and turns corrections that repeat into its own rules.

It starts with almost no rules on purpose. It grows from its own mistakes and from what you tell it.

Claude works with files and commands on your PC, not inside another app's window: for a tool like Amuse it can plan prompts and settings and read the images the tool saves, while you click inside the app.

## Install (Windows)

Claude Code needs a paid account: Pro, Max, Ultra, Team, Enterprise, or a Console (API billing) account; the free claude.ai plan does not include it. Open PowerShell and run:

```powershell
winget install Git.Git
winget install Anthropic.ClaudeCode
winget install Obsidian.Obsidian
```

Close and reopen PowerShell, tell Git who you are (your own name and email; they go into each commit), then sign in to Claude Code once by running `claude`:

```powershell
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

## First run

1. Use `git clone`, not "Download ZIP" (a ZIP has no history and cannot be backed up with git): `git clone https://github.com/symbolink10/starter-brain.git my-brain`, then `cd my-brain`.
2. Obsidian: "Open folder as vault" and pick that folder.
3. In the same folder run `claude` and trust the folder when asked. The repo ships one start hook (`_system/hooks/session-start.ps1`): it only reads two memory files, the last session card and the open topics, and prints them for Claude.
4. Check it worked: ask Claude what the start hook told it; it should name the `setup` topic.
5. Type `setup`. Answer one question at a time; you can stop anytime and continue in the next session.

## Every session

- The start hook shows Claude your last session and open topics, so you can just carry on.
- End with `/close`: Claude writes a short session card, updates the open topics and commits the vault locally.
- When Claude does something wrong, say so; it applies the fix at once. Say "always" or "from now on" (or correct the same thing twice) and it writes a rule in `70-Memory/Rules.md`.
- Claude Code's own automatic memory is switched off for this folder (`autoMemoryEnabled: false` in `.claude/settings.json`), so everything it learns stays in the vault where you can read it.

## What is where

`MAP.md` lists the folders. Your notes and projects are plain Markdown files, readable in Obsidian. `40-Knowledge/lessons.md` holds optional advice from the author's own setup; nothing there binds yours.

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

Images, video and model files stay out of git (`.gitignore`), so back up those folders separately.

Claude never pushes on its own; it asks you first every time.
