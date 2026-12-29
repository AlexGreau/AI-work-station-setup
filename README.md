# AI-work-station-setup

My Claude Code + Zed setup: my own skills plus a curated list of third-party plugins. Clone it on a new machine, run one script, done.

## What's in here

```
skills/                 Claude Code skills, mine plus selected third-party ones (one folder per skill, each with a SKILL.md)
claude/settings.json    Claude Code settings (model, tui, theme) and curated plugins, merged into ~/.claude/settings.json
CLAUDE.md               Which skill when, merged into ~/.claude/CLAUDE.md
zed/settings.*.json     Zed editor settings (Git Bash terminal on Windows)
install.ps1             Installer for Windows (PowerShell)
install.sh              Installer for macOS / Linux / WSL
```

## Set up a new workstation

First install Claude Code: `irm https://claude.ai/install.ps1 | iex` (Windows PowerShell) or `curl -fsSL https://claude.ai/install.sh | bash` (macOS / Linux / WSL). See https://docs.claude.com/en/docs/claude-code/setup.

**Windows (PowerShell):**

```powershell
git clone https://github.com/AlexGreau/AI-work-station-setup.git AI-work-station-setup
cd AI-work-station-setup
.\install.ps1
```

If PowerShell blocks the script, run `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned` once.

**macOS / Linux / WSL:**

```bash
git clone https://github.com/AlexGreau/AI-work-station-setup.git AI-work-station-setup
cd AI-work-station-setup
./install.sh
```

Then restart Zed, open a Claude Agent thread (agent panel → `+` → Claude Agent), and run `/login` once to sign in with your Claude subscription.

### Options

| Want to…                                   | Windows                          | macOS / Linux                    |
| ------------------------------------------ | -------------------------------- | -------------------------------- |
| Install skills into one project only        | `.\install.ps1 -Project C:\path` | `./install.sh --project ~/path`  |
| Scaffold the three project-level skills     | `.\install.ps1 -InitProject C:\path` | `./install.sh --init-project ~/path` |
| Leave Zed settings alone                    | `.\install.ps1 -SkipZed`         | `./install.sh --skip-zed`        |

By default skills go to `~/.claude/skills/` (available in every project). With the project option they go to `<project>/.claude/skills/` and exist only there.

### Customize project-level skills

`/design-principles`, `/project-goals`, and `/empirical-research` are project-level. The copies in this repo are templates. After a workstation install, scaffold them into each product repo, then tailor the first two to that project:

```bash
./install.sh --init-project ~/code/my-app
# Windows: .\install.ps1 -InitProject C:\code\my-app
```

`--init-project` / `-InitProject` copies the three skills into `<project>/.claude/skills/` and leaves any copy that is already there. It does not reinstall the workstation. If you run the installer interactively from inside a git repo (other than this one), it asks whether to scaffold those skills into the current directory. Non-interactive runs skip the prompt and print the command above.

Then open the project and run `/design-principles` and `/project-goals`. If a skill is still a template, the agent stops, drafts proposals from the repo README, ADRs, and docs, and customizes it with you. Write the result to that repo's `.claude/skills/`; do not put project-specific principles or goals in `~/.claude/skills/`. After that, `/empirical-research` checks new asks against the customized copies and against real code, benchmarks, or a small experiment.

Re-running `--project` / `-Project` keeps existing copies of these three skills so a later install does not wipe customization. Other skills are still replaced.

The installer backs up `~/.claude/settings.json` before adding plugins (your other settings are kept), merges the which-skill-when section of `CLAUDE.md` into `~/.claude/CLAUDE.md` (backing that file up first; your other instructions stay), and backs up any existing Zed `settings.json` before replacing it (`settings.json.bak-<timestamp>`).

## Add a skill

1. Create `skills/<skill-name>/SKILL.md` (plus any scripts or reference files the skill uses).
2. Commit and push.
3. On each machine: `git pull`, then re-run the installer.

To grab a skill from GitHub, use its *raw* URL:

```bash
mkdir -p skills/<skill-name>
curl -L -o skills/<skill-name>/SKILL.md https://raw.githubusercontent.com/<owner>/<repo>/main/<path>/SKILL.md
```

## Update

```bash
git pull
./install.sh        # or .\install.ps1 on Windows
```

## Skills included

| Skill | Invoke with | Source |
| ----- | ----------- | ------ |
| commit-style | Model-invoked on every commit: `feat/fix/chore/docs/style: <≤10 words>`, no AI attribution | mine |
| design-principles | /design-principles — customize per project before use | mine, after poteto's elemental skills |
| project-goals | /project-goals — customize per project before use | mine, after poteto's elemental skills |
| empirical-research | /empirical-research — check new asks against the two skills above | mine, after poteto's elemental skills |
| grill-me | /grill-me | [mattpocock/skills](https://github.com/mattpocock/skills) |
| grilling | Model-invoked, called by grill-me | [mattpocock/skills](https://github.com/mattpocock/skills) |
| doubt-driven-development | Model-invoked, for non-trivial decisions | [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills) |
| refactoring-ui | Model-invoked for colour, type, spacing, layout | [wondelai/skills@436074a61568d7805e94607bdedec4a73784a6da](https://github.com/wondelai/skills/tree/436074a61568d7805e94607bdedec4a73784a6da/refactoring-ui) |
| ux-heuristics | Model-invoked for usability review | [wondelai/skills@436074a61568d7805e94607bdedec4a73784a6da](https://github.com/wondelai/skills/tree/436074a61568d7805e94607bdedec4a73784a6da/ux-heuristics) |
| ux-accessibility | Model-invoked for contrast, keyboard, screen readers | [Pixel-Ridge/ux-research-skills@9a41da487a5796821f3145693cc62dcfacb85671](https://github.com/Pixel-Ridge/ux-research-skills/tree/9a41da487a5796821f3145693cc62dcfacb85671/skills/ux-accessibility) |
| ux-patterns | Model-invoked for tables, forms, empty states, errors, loading | [Pixel-Ridge/ux-research-skills@9a41da487a5796821f3145693cc62dcfacb85671](https://github.com/Pixel-Ridge/ux-research-skills/tree/9a41da487a5796821f3145693cc62dcfacb85671/skills/ux-patterns) |

## Curated plugins

Listed in `claude/settings.json`. Claude Code installs them the next time it starts. To add one, put its marketplace under `extraKnownMarketplaces` and `"<plugin>@<marketplace>": true` under `enabledPlugins`, then re-run the installer. On macOS/Linux the merge needs `jq`.

| Plugin | What it does | Source |
| ------ | ------------ | ------ |
| ponytail | Lazy senior dev mode: smallest complete change, plus review/audit skills | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) |
| pstack | poteto's (Lauren Tan) pstack ported to Claude Code: architect, interrogate, swarm, tdd, principles… | [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude) |
| modern-web-guidance | Google Chrome's guidance toward current web platform APIs (preview) | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance) |
| frontend-design | Distinctive UI design guidance | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| skill-creator | Create and evaluate skills | [anthropics/claude-plugins-official](https://github.com/anthropics/claude-plugins-official) |
| emil | Emil Kowalski's UI motion and design skills: animate, review-animations, improve-animations… | [emilkowalski/skills](https://github.com/emilkowalski/skills) |
| improve-claude-md | HumanLayer: rewrites CLAUDE.md with `<important if>` blocks for better adherence | [humanlayer/skills](https://github.com/humanlayer/skills) |
| visual-pr | HumanLayer: PRs with a concise visual outline for reviewers | [humanlayer/skills](https://github.com/humanlayer/skills) |
| narrow-react-prop-types | HumanLayer: narrows React prop types to live code paths | [humanlayer/skills](https://github.com/humanlayer/skills) |

Manual equivalent, inside Claude Code:

```
/plugin marketplace add DietrichGebert/ponytail
/plugin install ponytail@ponytail
/plugin marketplace add michael-denyer/pstack-claude
/plugin install pstack@pstack-claude
/plugin marketplace add GoogleChrome/modern-web-guidance
/plugin install modern-web-guidance@googlechrome
/plugin marketplace add emilkowalski/skills
/plugin install emil@emilkowalski
/plugin marketplace add humanlayer/skills
/plugin install improve-claude-md@skills
/plugin install visual-pr@skills
/plugin install narrow-react-prop-types@skills
```

## Not covered by this repo

- **Claude login**: per machine, run `/login` in a Claude Agent thread.
- **Git for Windows**: needed for the Git Bash terminal setting. Install from https://git-scm.com.
- **Project-specific config** (a project's own `CLAUDE.md`, `.claude/settings.json` permissions, and customized `/design-principles` and `/project-goals`): keep those in each project's own repo. The user-level which-skill-when section lives in this repo's `CLAUDE.md` and is merged into `~/.claude/CLAUDE.md`.
