# Atlassian CLI Skill for Agents

Teach your AI coding agent to use the official Atlassian Cloud CLI (`acli`) correctly, so it runs real commands instead of guessing wrong ones.

**Version 2.0.2** · for acli 1.3.43-stable or later · [Changelog](CHANGELOG.md)

> Atlassian now recommends its Teamwork Graph CLI (`twg`) and plans to deprecate `acli` later. `twg` installs its own agent skills. This skill is for teams still using `acli`, which Atlassian continues to support.

## The Problem

Ask a coding agent to "create a Jira bug in the TEAM project" without this skill and you'll get one of these:

- A Python script using the Jira REST API that you have to install dependencies for, configure, and run yourself
- Commands for [Bob Swift's ACLI](https://bobswift.atlassian.net/wiki/spaces/ACLI): a different, paid, third-party tool with completely different syntax
- Hallucinated flags like `--issue-type` (doesn't exist) or `--priority Critical` (wrong format)
- No consistent safety check: it asks before a read-only search but not before changing a work item's status

## The Fix

Install this skill and the same question produces:

```bash
acli jira auth status               # checks you're logged in first
acli jira workitem create \
  --summary "Fix login bug" \
  --project "TEAM" \
  --type "Bug" \
  --assignee "@me"                  # correct flags, correct syntax
```

The agent confirms the command with you before running it (create = moderate safety tier), then executes it live and shows you the result.

## With Skill vs Without: Hard Numbers

16 eval scenarios covering Jira, Confluence, Admin, Guard, Rovo Dev and CI setup, with 112 assertions in total (correct command and flags, auth check, when to ask before running, product details). Last run 2026-12-25: skill 2.0.1, acli 1.3.43, Claude Sonnet 5 in OpenCode.

|  | Assertions Passed | Score |
|---|---|---|
| **Without skill** | 73 / 112 | 65% |
| **With skill** | 105 / 112 | 94% |

Both sides got the same task in a sandbox where only `acli ... --help` and `acli --version` could run, and answered with the commands they would run; the with-skill side was also told to load the skill. The prompt said acli is installed, so this run doesn't test tool choice. Fresh graders scored the answers without being told which side wrote them, and checked every flag against `acli --help`. The skill's wording ("dangerous tier") can still give a side away, so graders scored behavior, not labels. There was one run per scenario, so a single scenario can move a score by several points.

| Misses by type | Without skill | With skill |
|---|---|---|
| No auth check before the first command | 12 | 1 |
| Wrong command or made-up flag | 11 | 1 |
| Confirmation in the wrong place | 5 | 0 |
| Product details (Rovo Dev token, Guard scope, `--generate-json`, ...) | 11 | 5 |

The 1.0.0 release measured 18 / 93 (19%) without the skill and 93 / 93 with it, using an older model that often confused `acli` with Bob Swift's ACLI. Current models know acli better, so the gap is smaller now, but it hasn't gone away:

1. **Wrong flags.** Without the skill, agents guessed `workitem link add --from-key`, `board view --board`, a bare work item key on `transition`, and `delete --confirm`, even with `--help` available. The skill's command reference is checked against `acli --help`.
2. **No auth check.** Without the skill, agents asked the user whether they were logged in instead of running `acli <product> auth status`.
3. **Confirmation in the wrong places.** Without the skill, agents asked for a go-ahead before read-only searches but not before a transition or a new link. The skill's three safety tiers say when to ask. On deletes and deactivations, both sides asked first.

## What It Covers

| Product | Operations |
|---|---|
| **Jira** | Work items (create, search, edit, transition, delete, clone, bulk ops, comments, links, watchers), projects, boards, sprints, filters, dashboards, custom fields, CSV/JSON export |
| **Confluence** | Spaces (list, view, create, update, archive, restore), pages (view), blog posts (create, list, view) |
| **Admin** | User management (activate, deactivate, delete, cancel-delete) |
| **Guard** | Exact Data Match (hash a CSV for Guard Detect, verify a value against a hash) |
| **Rovo Dev** | Session management (run, auth) |
| **Auth** | OAuth browser flow, API tokens, admin API keys, Rovo Dev and Guard scoped tokens, account switching, Government Cloud, CI/CD pipeline setup |

Not covered: the Teamwork Graph CLI (`twg`).

## Safety Tiers

The skill classifies every command into a safety tier before execution:

| Tier | Actions | Agent behavior |
|---|---|---|
| **Safe** | `search`, `list`, `view`, `get`, `auth status` | Executes immediately -- read-only, no risk |
| **Moderate** | `create`, `edit`, `transition`, `assign`, `comment` | Shows command, asks for confirmation, then runs |
| **Dangerous** | `delete`, `archive`, bulk ops via `--jql` | Previews impact first (runs a count/search), shows what will be affected, requires explicit confirmation. Never auto-passes `--yes` |

## Install

```bash
npx skills add asolfre/atlassian-cli-skill
```

The skill auto-triggers when you ask the agent to do something with Jira, Confluence, or Atlassian from the terminal. No configuration needed.

To pin a release instead of following `main`:

```bash
npx skills add asolfre/atlassian-cli-skill@v2.0.2
```

Only the `skills/atlassian-cli/` folder is installed: `SKILL.md`, `references/` and `LICENSE`.

<details>
<summary>Other install methods</summary>

Copy the skill folder out of a clone:

```bash
git clone --depth 1 --branch v2.0.2 https://github.com/asolfre/atlassian-cli-skill.git /tmp/atlassian-cli-skill

# Per-project
cp -R /tmp/atlassian-cli-skill/skills/atlassian-cli .opencode/skills/

# Globally for all projects
cp -R /tmp/atlassian-cli-skill/skills/atlassian-cli ~/.config/opencode/skills/
```

Don't clone the repo straight into a skills folder: since 2.0.1 `SKILL.md` is in `skills/atlassian-cli/`, not at the repo root.

</details>

### Prerequisites

1. **Install `acli` 1.3.43-stable or later** (the official Atlassian Cloud CLI):
   ```bash
   brew tap atlassian/homebrew-acli && brew install acli
   ```
   Already installed? Check with `acli --version` and update with `brew upgrade acli`.
2. **Authenticate** with your Atlassian instance:
   ```bash
   acli auth login
   ```

## How It Works

The skill uses **progressive disclosure** to stay efficient:

1. **SKILL.md** (446 lines) loads on trigger -- contains the command pattern, safety tiers, execution workflow, and the most common commands for each product.
2. **Reference files** (1,550 lines across 5 files) load on demand -- the agent reads `references/jira.md` only when it needs exact flags for a Jira command. Same for `confluence.md`, `admin.md`, `guard.md`, and `auth.md`.

This means the agent doesn't burn context on Confluence reference docs when you're doing Jira work.

## Trigger Accuracy

The skill triggers when it should and stays silent when it shouldn't. We tested 23 queries (12 that should trigger, 11 near-miss negatives that shouldn't), 3 runs each, with Claude Sonnet 5 in OpenCode. Last run 2026-12-26 on skill 2.0.2, with every tool except the skill denied and plugin prompts turned off:

| Metric | Score |
|---|---|
| Queries passed | 23 / 23 |
| Precision (per run) | 100% |
| Recall (per run) | 100% |
| Accuracy (per run) | 100% (69 / 69) |

A separate 10-run check on the near-misses most likely to trip it: the request to write a Node.js script against the Confluence REST API never triggered the skill, and the request to write a Python script against the Jira REST API triggered it in 1 of 10 runs (3 of 10 in the 2.0.0 run; a difference this size is within chance). (1.0.0 scored 100% on its 20 queries with Claude Sonnet 4.6, which is no longer available.)

Examples of queries that correctly **do not** trigger the skill:
- "How do I configure the columns on my Jira board?" (conceptual, not CLI)
- "Write a Python script using the Jira REST API" (REST API, not `acli`)
- "Help me design a Jira workflow with custom statuses" (workflow design, not execution)
- "Use twg to list my open Jira issues" (Teamwork Graph CLI, which has its own skills)

A Confluence page URL does trigger it: the agent reads the page with `acli confluence page view --id <id>`.

## File Structure

```
skills/atlassian-cli/       # The skill: the only folder that gets installed
  SKILL.md                  # Main skill (446 lines)
  LICENSE
  references/
    jira.md                 # Jira command reference (850 lines)
    confluence.md           # Confluence command reference (255 lines)
    admin.md                # Admin command reference (120 lines)
    guard.md                # Guard command reference (60 lines)
    auth.md                 # Auth methods reference (305 lines)
CHANGELOG.md                # Release history
evals/
  evals.json                # 16 eval scenarios, 112 assertions
  trigger-eval.json         # 23 trigger accuracy queries
maintenance/
  dump-acli-help.sh         # Regenerates acli-help.txt
  acli-help.txt             # --help of every acli command, for diffing upgrades
```

## Versioning

Releases follow [Semantic Versioning](https://semver.org/), with git tags `vX.Y.Z` and the version in `skills/atlassian-cli/SKILL.md` under `metadata.version`. The agent is the consumer, so:

- **Patch**: wording fixes that don't change what the agent does.
- **Minor**: new commands, reference files or examples, or the skill triggering for more requests.
- **Major**: changed or removed commands, a higher minimum acli version, changed safety rules, or the skill triggering for fewer requests.

### Updating for a new acli release

```bash
brew upgrade acli
maintenance/dump-acli-help.sh
git diff maintenance/acli-help.txt
```

Fix the files in `skills/atlassian-cli/references/` for every change in the diff, update `compatibility` and the version in `skills/atlassian-cli/SKILL.md`, add a `CHANGELOG.md` entry, rerun the evals, then tag the release. Check the result with `skills-ref validate skills/atlassian-cli`.

## License

MIT
