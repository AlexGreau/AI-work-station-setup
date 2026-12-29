---
name: design-principles
description: Durable, project-specific principles for product, architectural, and trade-off decisions, including concrete tie-breakers. Use when choosing between reasonable options, making an architecture or product call, or when two goals conflict. If this skill is still an uncustomized template, stop and customize it with the user before using it.
---

# Design principles

Principles are this project's decision rules. They pick a side when two reasonable options conflict. A slogan that never rules anything out is not a principle.

<!-- uncustomized-template -->

## Uncustomized-template guard

This file is a template until it is customized for one project.

Stop. Do not use these principles for any decision if any of these is true:

- This file still contains `uncustomized-template`
- Any `{{PLACEHOLDER}}` remains
- The Principles section still says the entries are examples
- This skill was loaded from the user-level skills directory (`~/.claude/skills/` or `~\.claude\skills\`) and the current repo has no customized copy at `.claude/skills/design-principles/SKILL.md`

When the guard fires:

1. Do not apply the template text.
2. Read the repo README, `CLAUDE.md` / `AGENTS.md`, ADRs, and other docs. Draft proposed principles from that evidence.
3. Interview the user. Each principle needs a name, a tie-breaker of the form "when X conflicts with Y, prefer X", and a one-line rationale. Get explicit sign-off.
4. Write the customized skill to `<repo>/.claude/skills/design-principles/SKILL.md`. Remove the `uncustomized-template` marker and every placeholder.
5. Never write project-specific principles into the user-level skills directory.

If `/project-goals` is also still a template, customize that in the same pass.

## Principles

Replace every placeholder. These examples are not this project's rules.

### {{PRINCIPLE_1_NAME}}

When {{X}} conflicts with {{Y}}, prefer {{X}}.

Rationale: {{WHY}}

### {{PRINCIPLE_2_NAME}}

When {{X}} conflicts with {{Y}}, prefer {{X}}.

Rationale: {{WHY}}

### {{PRINCIPLE_3_NAME}}

When {{X}} conflicts with {{Y}}, prefer {{X}}.

Rationale: {{WHY}}

## How to apply

1. Load this skill before proposing options.
2. Name the one to three principles that actually bear on the decision.
3. For each, state the choice it forces and why.
4. If two principles conflict, say so, apply the higher one in this list, and flag the tension.
5. If none cover the case, make the call, mark it as a gap, and propose a new principle. Do not silently invent project law.

End a decision that used this skill by naming each principle that changed the choice. If none applied, say so.

## Maintaining

- Amend or retire a principle that stops deciding well. Do not pile on a competing rule.
- Propose edits with evidence. The user approves changes to this file.
- If `/empirical-research` keeps contradicting a principle, the principle is the candidate for change.
