---
title: Lessons from the author's own setup
type: note
created: 2026-11-28
---
# Lessons from the author's own setup

Advice, not rules. Read a group when you start that kind of work or hit that wall; adopt a line as a rule only when your own experience or your user says so.

## Memory and rules

- Few rules beat many: each rule costs attention in every session it loads.
- A rule born in one case is kept as narrow as that case; widened too early, it misfires on the next one.
- A rule that blocks the work is cut; its purpose was to help the work.
- Write a rule once, in one place; point to it elsewhere. Copies drift apart and nobody knows which one holds.
- Every rule line carries its reason. When the reason stops holding, you can see that the rule should go.
- Not every remark is a rule. A small preference can simply be remembered; a fact about one item belongs in that project's note.
- A rules file without `paths` frontmatter loads in every session and costs context; scope it to the files it governs unless every task needs it.
- Rules hidden in tool configs, prompt preambles or templates steer work that nobody reviews; keep rules where rules are read.
- Rules about keeping the brain tidy must not block tidying it; an audit required before every small edit makes edits stall.
- Keep start-of-session lines short with what is open first; summaries get cut, and the open part was what got lost.
- A file that carries no information (an empty log, a receipt of a run that did nothing) is not worth keeping.
- Obsidian rewrites its own settings from memory while it runs; edits to `.obsidian/` made meanwhile are lost.

## Honesty in reports

- Measure, do not estimate: sizes, counts, durations come from a command, or they are labelled a guess.
- Say "done" only after you opened the result. A script's own "DONE" line is not proof.
- With every "tests pass", say what the tests cover (logic, render, device) and what they do not; users act on what you say works.
- A crash or wrong output starts with the primary log, not a theory; a cause without evidence is "unproven".
- The same fault twice changes the method; a third try of one recipe wastes the user's time.

## Working with sub-agents

- An agent's report is a claim: re-run its test or open its artifact before you pass it on.
- Brief the task (goal, paths, what to return, when to stop), not your conclusion; an agent handed a hypothesis tends to confirm it.
- Route by difficulty: small lookups to a small model, builds and reviews to a strong one; a tiny job is cheaper done yourself than briefed.
- Push, publish and send stay with the main session and the user's word; an agent cannot see whether the user said yes.
- Agent files need valid YAML frontmatter; quote a description that holds a colon, or the agent silently disappears from the list.
- A reviewer that must build something builds to a scratch folder, never over the file that ships.

## Code and tools

- Run a new script once on one item, including a known failure case, and read the output before calling it working.
- A launch command only launches: write the files it needs first, and say "running" only after its first output appeared.
- A scripted edit keeps the file's line endings; check `git diff --numstat` shows only the lines you meant.
- Commit by path when others work in the same repo; `git add -A` sweeps their half-done work into your commit.
- A library or platform behaviour you rely on is an assumption until a tiny test or a source proves it.
- Gate a push, deploy or install on green tests (`&&`, not `;`).
- Anything slower than about two seconds should show progress; a silent wait reads as a freeze.
- Images, video and model files stay out of git; they bloat the repo and cannot be diffed.
- A feature that brings in new legal duties (payments, personal data, a new country) gets its cost named before any build.

## Image generation

- Real references first: for anything real, find current real images and say what each one gives. No generation from memory alone.
- Write the target before the first draw: what it is, what it is for, and what makes it fail.
- Name cost and time up front, measured or labelled a guess; paid runs wait for the user's yes.
- Heavy local models: add up the model files a run loads and check free memory first; over about half of it, stop. One heavy job at a time.
- One change per round, and name what is new against the last result; two changes at once teach nothing.
- Open every output whole before showing it; thumbnails hide faults. Label results honestly: candidate, raw, or failed and why.
- How a tool or model behaves on this machine (install path, version, models, speed, memory) goes in a tool note, never in rules; nothing is assumed from another PC.
- A taste correction about one image stays with that image; it becomes a rule, in the user's own words, when they say "always" or it comes a second time.
