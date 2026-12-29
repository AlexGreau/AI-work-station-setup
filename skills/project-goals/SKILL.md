---
name: project-goals
description: How success is measured for this project and each of its subsystems, including observable outcomes, non-goals, quality bars, and eval criteria. Use when judging whether work is good enough, before optimizing, or when a change needs a success criterion. If this skill is still an uncustomized template, stop and customize it with the user before using it.
---

# Project goals

Goals say whether the work succeeded. A goal without an observable measure is a wish.

<!-- uncustomized-template -->

## Uncustomized-template guard

This file is a template until it is customized for one project.

Stop. Do not judge work against these goals if any of these is true:

- This file still contains `uncustomized-template`
- Any `{{PLACEHOLDER}}` remains
- The Goals section still says the entries are examples
- This skill was loaded from the user-level skills directory (`~/.claude/skills/` or `~\.claude\skills\`) and the current repo has no customized copy at `.claude/skills/project-goals/SKILL.md`

When the guard fires:

1. Do not apply the template text.
2. Read the repo README, `CLAUDE.md` / `AGENTS.md`, ADRs, and other docs. Draft proposed project goals, subsystem goals, non-goals, and quality bars from that evidence.
3. Interview the user. Each goal needs an observable outcome, how it is measured, and a quality bar. Get explicit sign-off.
4. Write the customized skill to `<repo>/.claude/skills/project-goals/SKILL.md`. Remove the `uncustomized-template` marker and every placeholder.
5. Never write project-specific goals into the user-level skills directory.

If `/design-principles` is also still a template, customize that in the same pass.

## Goals

Replace every placeholder. These examples are not this project's goals.

### Project

- Outcome: {{OBSERVABLE_OUTCOME}}
- Measure: {{HOW_TO_MEASURE}}
- Quality bar: {{PASS_FAIL_BAR}}
- Non-goals: {{WHAT_THIS_PROJECT_WILL_NOT_DO}}

### {{SUBSYSTEM_NAME}}

- Outcome: {{OBSERVABLE_OUTCOME}}
- Measure: {{HOW_TO_MEASURE}}
- Quality bar: {{PASS_FAIL_BAR}}
- Serves: {{PROJECT_GOAL_IT_SUPPORTS}}

## How to apply

1. Before a change, name the goal it serves, or say honestly that it serves none.
2. After a change, report the measure before and after. "Should be better" is not a result.
3. If a target moves and a quality bar fails, the change is not done. Escalate the trade-off against `/design-principles`.
4. When goals conflict, the order in this file is the priority. Flag recurring conflicts.

## Maintaining

- Measure the baseline before setting a target.
- Prefer measures an agent can run: tests, benchmarks, evals, logs, bundle size, build time.
- Propose edits with evidence. The user approves changes to project-level goals.
