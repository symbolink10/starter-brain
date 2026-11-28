---
name: brain
description: "Memory protocol of this brain. Use at session close (/close, or when the user says they are done for now), when the user corrects you, when a 70-Memory file is over its limit, and for a self-review when rules start to cost time."
---

# brain: memory protocol

The vault is shared memory. Apply the protocol that was triggered; each leaves a trace.

## 1. Session close

1. Read `70-Memory/Last-Session.md`. This session's id is on the start hook's "Session id" line.
2. If a card of this session exists, update only it; otherwise add a new card right below the format paragraph, above the others. Never change another card.
3. At most 5 bullets, each starting with one of these exact labels (the start hook picks the last three): `- Done:`, `- Decided:`, `- Open:`, `- Next:`. Link to facts (`[[full/path]]`) instead of repeating them. Add one bullet: what the user had to tell you that you could have seen yourself (or "none"); the second time the same thing comes up, it becomes a rule in `70-Memory/Rules.md`.
4. `70-Memory/Topics.md`: update the changed topic (dated, at most 160 chars, what is open first); a closed topic leaves and becomes a line in `70-Memory/Ledger.md`; add new open topics.
5. An important event (decision, first, turning point): append `- YYYY-MM-DD · event` to `70-Memory/Ledger.md`.
6. Measure the memory files (`wc -m 70-Memory/*.md`); over a `limit_chars`: protocol 3.
7. Look at `git status` for media, secrets or private data, then commit the vault locally (`Session close <id>: <one line>`). If the commit fails because git has no user name or email, ask the user for theirs and set it with `git config --global`; never invent one. Run `git status -sb`; tell the user about unpushed commits or a missing backup. Never push without their yes.
8. Tell the user in two lines what was saved.

## 2. Correction to rule

A correction often fits only that moment; rules written from single moments pile up and block the next case.

1. Apply the correction at once.
2. Write it as a rule only when the user says "always" or "from now on", or when the same correction comes a second time: one line in `70-Memory/Rules.md` in the format its head defines, kept as narrow as the case it came from. Tell the user where it went, in one line.
3. A correction about one item or one moment is a fact of that work, not a rule: one dated line in its plan or project note (`- YYYY-MM-DD · correction: ...`), so a second coming can be recognised.
4. Unsure: apply it and wait for the second time.

## 3. Over limit: archive

1. Take the oldest sections of the file over its limit (bottom cards, oldest topics).
2. Append them verbatim to `90-Archive/memory/<file>-YYYY-MM.md`; never summarise.
3. Remove them from the source only after the archive write succeeded.
4. `Core.md` is never archived by age: over its limit, tighten it with the user and move detail into notes it links to.

## 4. Self-review

When rules start to cost time, after about 15 sessions, or at the user's word.

1. Read `70-Memory/Rules.md` (and any `.claude/rules/` files) with four questions: rules that conflict, rules written twice, rules whose reason no longer holds, rules that only slow the work.
2. Your own rules: merge, rewrite or cut them; the old text goes to `90-Archive/rules/`. Rules in the user's words: propose the change, never make it alone.
3. Past about 40 rules: split by kind of work into path-scoped `.claude/rules/` files (see the head of `70-Memory/Rules.md`).
4. Tell the user in a few lines what changed and why.
