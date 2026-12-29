<!-- ai-work-station-setup:start -->
# Which skill when

- Making a product, architecture, or trade-off decision: /design-principles (customize per project first)
- Judging whether work succeeded, or setting a quality bar: /project-goals (customize per project first)
- Evaluating a new ask, feature, or idea: /empirical-research against those two, checked in real code, a benchmark, or a small experiment
- Planning a feature or stress-testing an idea: grill-me, then pstack
- Choosing colours, type, spacing, layout: refactoring-ui
- Deciding which component or layout fits (tables, forms, empty states, errors, loading): ux-patterns
- Writing the HTML/CSS: Modern Web Guidance (Chrome's modern-web-guidance skill, native semantic HTML first)
- Motion and micro-interactions: Emil Kowalski's skills
- Reviewing a screen before merge: ux-heuristics (usability) plus ux-accessibility (contrast, keyboard, screen readers)

Decide with the first three. Plan with grill-me, design with refactoring-ui and ux-patterns, build with Modern Web Guidance and Emil, review with the last two.

/design-principles and /project-goals ship as templates. Customize them per repo into `.claude/skills/` before using them for decisions. If either still has template placeholders, stop and tailor it with the user (draft from the repo README, ADRs, and docs). Project copies override the workstation templates. /empirical-research flags any conflict with the customized principles or goals.

Alex's own skills win on any conflict; then Modern Web Guidance decides implementation details and Emil's skills decide motion; the UX skills decide design. Motion sections in refactoring-ui defer to Emil's skills.
<!-- ai-work-station-setup:end -->
