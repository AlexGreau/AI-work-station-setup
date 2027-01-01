---
name: empirical-research
description: Research a new ask, feature, or idea against this project's /design-principles and /project-goals, checked against real code, benchmarks, or a small experiment rather than speculation. Use when someone proposes something new, when choosing between approaches, or when a claim is asserted without evidence. Flag any conflict with existing principles or goals.
---

# Empirical research

New asks are judged against this project's principles and goals, then checked against evidence. Speculation is not a verdict.

## Before researching

1. Load `/design-principles` and `/project-goals` for this repo. Prefer the copies in `.claude/skills/`.
2. If either skill is missing or still an uncustomized template, stop. Customize those with the user first. Research can still gather facts, but it cannot adopt or reject against generic placeholders.
3. Restate the ask as a claim that could be wrong: what should change, how we would know, and which principle or goal it touches.

## Procedure

1. **Principles.** Name the principles the ask touches. A clear violation is a fast reject or adapt. If the ask exposes a gap or a conflict, flag it. The principle may be the thing that needs to change.
2. **Goals.** Name the goal metric that should move, the current baseline if known, and the quality bar at risk. If the baseline is unknown, measuring it is the first check.
3. **Cheapest falsifying check.** Run the smallest check that could prove the idea wrong, in this order: look it up in the repo and docs; measure what already exists; a timeboxed spike; an eval or benchmark against the baseline. Do not start with a full build.
4. **Evidence.** Record the method so the number can be reproduced. Separate what was observed from what is inferred. Check real code, a benchmark, or a small experiment. Do not treat a plausible story as evidence.
5. **Verdict.** End with exactly one of:
   - **Adopt** — evidence supports it; say how success will be verified after shipping.
   - **Adapt** — the idea survives in modified form; say what evidence forced the change.
   - **Reject** — evidence or a principle kills it; name the killing fact.
   - **Ask** — the remaining unknown is a human judgment call, not a measurable fact. Ask the specific question. Do not use Ask to skip a check you can run.
6. **Conflicts.** If the evidence contradicts a principle or a goal, flag that conflict and propose the amendment. Do not edit those skills unless the user approves.

## Effort

- Cheap and reversible: steps 1–3 and a short verdict.
- Expensive or hard to undo: full procedure, threshold set before seeing the numbers, quality bars measured.

## Output

Lead with the verdict, then the evidence, then any conflict with `/design-principles` or `/project-goals`. A summary with no verdict, or a verdict with no check, has not finished this skill.
