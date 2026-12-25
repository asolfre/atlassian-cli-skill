# Changelog

All notable changes to this skill are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this skill adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [2.0.2] - 2026-12-25

### Fixed
- The auth check now names each product's own `auth status`. `acli auth status` only shows the
  OAuth login for Jira and Confluence, but the skill presented it as the general check, so an agent
  used it before admin user commands, which need `acli admin auth status`. Found by the eval rerun
  with and without the skill (README).

## [2.0.1] - 2026-12-23

### Changed
- The skill moved from the repo root to `skills/atlassian-cli/`. `npx skills add` and
  `npx skills update` now install only `SKILL.md`, `references/` and `LICENSE`, not the README,
  changelog, evals or help dump. `npx skills update` looks the skill up again by name when its
  path changes. If an update fails or leaves the old files behind, run
  `npx skills remove atlassian-cli` and add the skill again.
- If you installed by cloning the repo into a skills folder, a `git pull` now leaves the skill in
  `skills/atlassian-cli/`. Copy that folder into your skills folder instead (see the README).

### Fixed
- `acli feedback` documents its `--time` (`-t`) and `--attachments` (`-a`) flags.

## [2.0.0] - 2026-12-17

Verified against acli 1.3.43-stable (`maintenance/acli-help.txt`).

### Added
- `references/guard.md`: Atlassian Guard Exact Data Match (`guard edm hash`, `guard edm verify`).
- Guard auth, Government Cloud (`config gov-cloud`), and Jira/Confluence `auth switch` in `references/auth.md`.
- Jira commands: `board view`, `filter view`, `filter list-columns`, `field restore`,
  `workitem list-watchers`, `workitem link delete`, and full flag tables for `blog view`,
  `field create`, `filter update`, `project update`, `comment list` and `comment update`.
- `list-sprints --state` and the pagination/CSV flags of `board list-projects` and `list-sprints`.
- Deprecated-command table in `references/jira.md`.
- `license`, `compatibility` and `metadata.version` in the `SKILL.md` frontmatter.
- `maintenance/dump-acli-help.sh` and its output `maintenance/acli-help.txt`, to diff acli
  upgrades.
- Pointer to the Teamwork Graph CLI (`twg`), which Atlassian now recommends.
- Reading a Confluence page from its URL: the skill takes the page ID from the URL and runs
  `confluence page view`.

### Changed
- **Breaking:** requires acli 1.3.43-stable or later.
- **Breaking:** the deprecated `board get`, `filter get`, `filter get-columns`, `field cancel-delete`
  and `workitem watcher list` are replaced by `board view`, `filter view`, `filter list-columns`,
  `field restore` and `workitem list-watchers`.
- The description now triggers for Atlassian Guard and for Confluence page URLs, and excludes
  Teamwork Graph CLI (`twg`) requests and code that calls the Jira or Confluence REST API in any
  language.

### Fixed
- Wrong flags: `board list-projects`/`list-sprints --id` (was `--board-id`),
  `field update`/`delete --id` (was `--field-id`), `filter add-favourite --filter-id`
  (was `--id`), `filter list-columns --key` (was `--id`), `comment update`/`delete --id`
  (was `--comment-id`), `attachment delete --id` only (no `--key` or `--attachment-id`),
  `watcher remove --user` (was `--account-id`).
- `project update` selects the project with `--project-key`; `--key` sets a new key.
- `admin auth login` needs `--email` and `--token`; `admin auth switch` takes `--org`.
- `admin user cancel-delete` also takes `--from-file`, `--ignore-errors` and `--json`.
- `-j` is a short form of `--jql` only on `workitem search`.
- CI examples use `mysite.atlassian.net` (was `.atlassian.com`).
- The "Transition is not valid" fix no longer says viewing a work item shows its transitions;
  acli has no command that lists them.
- `references/admin.md` says the admin user commands have no `--yes` flag, so the agent
  confirms before running them.
- The safety tiers name `create-bulk` and `restore` as moderate.

## [1.0.0] - 2026-05-24

### Added
- First release: `SKILL.md` with safety tiers and the execution workflow, Jira, Confluence,
  admin and auth references, 13 evals and 20 trigger queries.

[2.0.2]: https://github.com/asolfre/atlassian-cli-skill/compare/v2.0.1...v2.0.2
[2.0.1]: https://github.com/asolfre/atlassian-cli-skill/compare/v2.0.0...v2.0.1
[2.0.0]: https://github.com/asolfre/atlassian-cli-skill/compare/v1.0.0...v2.0.0
[1.0.0]: https://github.com/asolfre/atlassian-cli-skill/releases/tag/v1.0.0
