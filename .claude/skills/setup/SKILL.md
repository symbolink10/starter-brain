---
name: setup
description: "First-run interview of this brain. Use when the user types setup or /setup, says hello in a fresh vault, asks the brain to get to know them, or when CLAUDE.md or 70-Memory/Core.md still holds double-brace placeholders. Also resumes a parked interview."
---

# setup: getting to know the user

Goal: learn who the user is, what they want this brain for and how they like to work, measure the machine, and write it into memory so every later session starts from it.

## How to ask

- One question at a time, in plain words; never a form or a list of questions. A short follow-up is fine when an answer is vague.
- The first question is in English; from then on use the language the user picks.
- The user's words are kept verbatim as Stated lines with the date. Your inferences are marked Inferred and wait for a yes; never write a guess as a fact.
- Write each answer down as soon as it is given: into its placeholder, or verbatim under "Interview state" in `tasks/plan-start.md`. Nothing waits for the end of the interview.
- The user is tired or says stop: park it. Mark the next unanswered step under "Interview state", then close as usual (`brain` skill, protocol 1); resume there next session.

## Steps

1. Which language to speak; what to call the user; a name for the brain (offer two or three if they want ideas).
2. What they do; what they want this brain for; the first goal and what "good" looks like for it.
3. How they like to work: short or detailed answers, how often to ask before deciding, what annoys them in an assistant.
4. The machine, measured, not asked. Run these read-only PowerShell commands and write the results to `40-Knowledge/machine.md` (dated):
   - `Get-CimInstance Win32_VideoController | Select-Object Name, DriverVersion`, and `nvidia-smi --query-gpu=name,memory.total --format=csv` when present (AdapterRAM is unreliable above 4 GB); for any vendor, including AMD and Intel, the driver's registry value (write "unknown" when it is absent):
     `Get-ItemProperty 'HKLM:\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0*' | Where-Object DriverDesc | ForEach-Object { [pscustomobject]@{ Name = $_.DriverDesc; VRAM_GB = if ($_.'HardwareInformation.qwMemorySize') { [math]::Round([double]$_.'HardwareInformation.qwMemorySize' / 1GB, 1) } else { 'unknown' } } }`
     (an integrated GPU reports only its small dedicated part; it shares system RAM beyond that)
   - `Get-CimInstance Win32_OperatingSystem | Select-Object Caption, TotalVisibleMemorySize, FreePhysicalMemory`
   - `Get-CimInstance Win32_Processor | Select-Object Name, NumberOfCores`
   - `Get-Volume | Where-Object DriveLetter | Select-Object DriveLetter, SizeRemaining, Size`
   - `git --version`, `py --version`, `uv --version` (a missing tool is written as missing; nothing is installed without the user's yes)
   Then ask which folders the brain may use and which it must never read, write or list.
5. Limits: what needs a yes every time (spending, publishing, pushing, sending, anything else they name); private matters that never enter the vault; whether the vault is backed up. Run `git remote -v`: a remote the user does not own (where the kit came from) is explained and, on their yes, removed with `git remote remove origin`. Creating their own private remote is their action; the README shows how.
6. Their Claude plan and which models they can use, as they state it; unknown stays "unknown".

## Placeholders

| Placeholder | File | Step |
| --- | --- | --- |
| `{{BRAIN_NAME}}`, `{{USER_NAME}}` | `CLAUDE.md`, `70-Memory/Core.md` | 1 |
| `{{LANGUAGE}}` | `CLAUDE.md` | 1 |
| `{{USER_WORK}}`, `{{BRAIN_PURPOSE}}`, `{{FIRST_GOAL}}` | `70-Memory/Core.md` | 2 |
| `{{WORK_STYLE}}` | `70-Memory/Core.md` | 3 |
| `{{FOLDERS}}` | `70-Memory/Core.md` | 4 |
| `{{APPROVALS}}`, `{{PRIVATE}}`, `{{BACKUP}}` | `70-Memory/Core.md` | 5 |
| `{{CLAUDE_PLAN}}` | `70-Memory/Core.md` | 6 |
| `{{SETUP_DATE}}` | `70-Memory/Core.md` frontmatter | today |

Each value is short; detail goes to a note. Templates in `_templates/` use Obsidian's lowercase `{{title}}` and `{{date}}`: those stay in the templates and are replaced with real values in every file created from one.

## When the interview is done

1. Fill every placeholder; `grep -n "{{[A-Z_]*}}" CLAUDE.md 70-Memory/Core.md` must print nothing. Remove the setup-check paragraph from `CLAUDE.md`.
2. The first project: `30-Projects/<name>/<name>.md` from `_templates/Project.md`, the goal in the user's words; a link line in `30-Projects/30-Projects.md`.
3. A plan for the first goal in `tasks/` from `_templates/Plan.md`, shown to the user for a yes. For image work, read the image group of `40-Knowledge/lessons.md` first.
4. `tasks/plan-start.md`: interview state, a log line for stage 1.
5. Close as usual (`brain` skill, protocol 1): a card, the `[setup]` topic replaced by the first project's topic, a Ledger line, a local commit.
6. Tell the user in a few lines: what you now know, what you measured, what you will do next, what you still need from them.
