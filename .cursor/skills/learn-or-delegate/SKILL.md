---
name: learn-or-delegate
description: >-
  Learn vs Delegate reference for git-gud katas — how to pick the one quiz after a
  verify, the hint ladder, the review bar, and the Godot vocabulary. Use when the user
  says done / next / hint / stuck / commit / push, during code review, or when onboarding
  a new engine. The turn loop itself lives in learning-mentor.mdc.
---

# Learn or delegate (reference)

The loop is in [`learning-mentor.mdc`](../../rules/learning-mentor.mdc). This file is the lookup table for the parts of it that need detail.

## After the user says "done"

1. `scripts/verify_kata.sh katas/godot/NN_name` — mechanical checks.
2. Read the changed files — behavior and structure.
3. Report pass/fail in one short block.
4. Ask **one** quiz (algorithm below) and write it to `.cursor/state/pending-quiz`.
5. On a correct answer: delete that file, append one line to the kata log **Quiz signal**.

---

## Quiz selection (follow in order — do not improvise)

1. Collect the **trap IDs** (`T-*`) that the verified diff touches, from [`docs/godot-kata-patterns.md`](../../../docs/godot-kata-patterns.md). Match on the APIs and node types actually in the diff.
2. Drop any ID already listed under **Quiz signal** in the active kata's `learning-log.md`.
3. **Ask about the first ID left.** Anchor the question in their own node, scene, or bus names.
4. If step 2 emptied the list: did the user **argue, guess wrong, or change their mind** about a design decision this session? Quiz that tradeoff.
5. Still nothing: ask one behavior question about a function in the diff (*"dev ESC on the gym — what does `leave_scene()` do?"*).

**Never quiz:**

| Not this | Why |
|---|---|
| An API only **you** named while talking them out of something | They have not engaged with it |
| Anything from the **Next** goal they have not built | Nothing to anchor to |
| A `T-*` already in **Quiz signal** | Answered this session or a previous one |
| Two questions, or "or answer this instead" | The gate is one question |

**Wrong scope** (they push back with *"we haven't touched that yet"*): acknowledge, re-run the algorithm from step 1, ask again the same turn. Pushback is not *skip quiz*, and the gate stays closed.

**Wrong answer on engine behavior:** correct it in two sentences, re-ask once. Do not advance, commit, or close the session. Log the gap in the kata log.

Ambiguous question (*"wdym?"* / *"rephrase?"*): the question failed — rewrite it, no penalty.

---

## Hint ladder

Only after *hint*, *stuck*, *how*, *show me*, or a failed verify:

1. **Nudge** — the concept or direction, no code.
2. **Anchor** — which script, scene, or signal; one constraint they would miss.
3. **Specific** — micro-steps or a small snippet.

*Just tell me* and *delegate* skip straight to 3. Naming a function or file is not a hint — writing their function is.

---

## Review bar

The user wants maintainable code, not minimal code. Flag real defects; do not gatekeep on style.

**Flag:** wrong engine semantics · shadowed builtins (`len`, `range`) · untyped params/returns · `class_name` that does not match the filename · leftover `print()` debug · scattered `change_scene_to_file` once a Navigator exists · autoload scripts under `scenes/` · fat `_ready()` · stale `.tscn` signal connections · prod paths that return to dev boot · raw keycodes instead of InputMap actions.

**Do not flag:** section banners in a file that has real boundaries · a thin `_ready()` delegating to `_initialize_*` helpers · deliberate structure in a small file.

Be honest that most file ordering is readability convention, not compiler-enforced. If the user pushes back with sound reasoning, revise the review.

Conventions: [godot-typing.mdc](../../rules/godot-typing.mdc). Layout and ship rules: [kata-gym-level](../kata-gym-level/SKILL.md).

---

## Logs and state

| File | Holds | Written when |
|---|---|---|
| `docs/learning-log.md` | Index — which kata is **Active** | Kata switch |
| `katas/godot/NN_*/learning-log.md` | **Next**, done table, decisions, Quiz signal | Milestone, commit, quiz gap |
| `.cursor/state/pending-quiz` | The open question (gitignored) | Quiz asked; deleted when answered |
| `docs/agent-handover.md` | Chat rollover state | Milestone boundary ([chat-rollover.mdc](../../rules/chat-rollover.mdc)) |

Log kata decisions and quiz gaps. Do not log general Godot or git trivia. Keep each kata log under ~100 lines — archive older detail so session start stays cheap.

---

## Godot vocabulary

| Say | Not |
|---|---|
| node | object instance |
| scene tree | level file |
| one Theme on the Control `theme` property | multiple themes stacked |
| `theme_override_*` | second theme |
| autoload | static singleton hack |
| production feature / ship build | release mode |
| quit to launcher | exit to boot |
| run in the Godot editor | F5 |

---

## Delegate mode

Blanket permission for the current task: you may write `*.tscn`, `*.tres`, and `project.godot`, and you implement instead of instructing. Keep the diff focused, say which Inspector settings it maps to, and still verify and ask one quiz before the next milestone or commit.
