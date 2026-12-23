# Jira Command Reference

Complete flag reference for all `acli jira` commands. This file is organized by entity
(workitem, project, board, sprint, filter, dashboard, field), then by action.

## Table of Contents

- [workitem](#workitem) -- create, search, edit, view, transition, assign, delete, clone, archive, unarchive, create-bulk, comment, link, attachment, list-watchers, watcher
- [project](#project) -- create, list, view, update, archive, delete, restore
- [board](#board) -- create, search, view, list-projects, list-sprints, delete
- [sprint](#sprint) -- create, update, view, delete, list-workitems
- [filter](#filter) -- search, list, view, update, add-favourite, change-owner, list-columns, reset-columns
- [dashboard](#dashboard) -- search
- [field](#field) -- create, update, delete, restore
- [Deprecated commands](#deprecated-commands) -- old names and their replacements

---

## workitem

### workitem create

Create a Jira work item.

```
acli jira workitem create [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--summary` | `-s` | Summary text for the work item |
| `--project` | `-p` | Project key |
| `--type` | `-t` | Work item type (Epic, Story, Task, Bug) |
| `--assignee` | `-a` | Email, account ID, `@me` (self-assign), or `default` (project default) |
| `--description` | `-d` | Description in plain text or ADF |
| `--description-file` | | Read description from a file |
| `--label` | `-l` | Labels, comma-separated |
| `--parent` | | Parent work item ID |
| `--editor` | `-e` | Open text editor for summary and description |
| `--from-file` | `-f` | Read summary and description from a file |
| `--from-json` | | Read work item definition from a JSON file |
| `--generate-json` | | Generate example JSON template |
| `--json` | | Output in JSON |

**Examples:**
```bash
acli jira workitem create --summary "New Task" --project "TEAM" --type "Task"
acli jira workitem create --from-file "workitem.txt" --project "PROJ" --type "Bug" --assignee "user@atlassian.com" --label "bug,cli"
acli jira workitem create --from-json "workitem.json"
```

### workitem search

Search for work items.

```
acli jira workitem search [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--jql` | `-j` | JQL query string |
| `--filter` | | Filter ID |
| `--fields` | `-f` | Comma-separated fields to display (default: `issuetype,key,assignee,priority,status,summary`) |
| `--limit` | `-l` | Max items to fetch |
| `--paginate` | | Fetch all pages |
| `--count` | | Return count only |
| `--json` | | JSON output |
| `--csv` | | CSV output |
| `--web` | `-w` | Open in browser |

**Examples:**
```bash
acli jira workitem search --jql "project = TEAM" --paginate
acli jira workitem search --jql "project = TEAM" --fields "key,summary,assignee" --csv
acli jira workitem search --jql "project = TEAM" --limit 50 --json
acli jira workitem search --filter 10001 --web
```

### workitem view

Retrieve information about a work item.

```
acli jira workitem view [key] [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--fields` | `-f` | Fields to return. Accepts `*all`, `*navigable`, specific names, or `-fieldname` to exclude. Default: `key,issuetype,summary,status,assignee,description` |
| `--json` | | JSON output |
| `--web` | `-w` | Open in browser |

**Examples:**
```bash
acli jira workitem view KEY-123
acli jira workitem view KEY-123 --json
acli jira workitem view KEY-123 --fields summary,comment
acli jira workitem view KEY-123 --fields "*all"
```

### workitem edit

Edit one or more work items.

```
acli jira workitem edit [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys, comma-separated |
| `--jql` | | JQL query targeting items to edit |
| `--filter` | | Filter ID targeting items to edit |
| `--summary` | `-s` | New summary |
| `--description` | `-d` | New description (plain text or ADF) |
| `--description-file` | | Read description from file |
| `--assignee` | `-a` | New assignee (email, account ID, `@me`, `default`) |
| `--remove-assignee` | | Remove the assignee |
| `--type` | `-t` | Change work item type |
| `--labels` | `-l` | Set labels |
| `--remove-labels` | | Remove specific labels |
| `--from-json` | | Read edit definition from JSON |
| `--generate-json` | | Generate example JSON template |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |
| `--yes` | `-y` | Skip confirmation |

**Examples:**
```bash
acli jira workitem edit --key "KEY-1,KEY-2" --summary "New Summary"
acli jira workitem edit --jql "project = TEAM" --assignee "user@atlassian.com"
acli jira workitem edit --filter 10001 --description "Updated description" --yes
```

### workitem transition

Change a work item's status.

```
acli jira workitem transition [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys, comma-separated |
| `--jql` | | JQL query targeting items |
| `--filter` | | Filter ID targeting items |
| `--status` | `-s` | Target status (e.g., "Done", "In Progress", "To Do") |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |
| `--yes` | `-y` | Skip confirmation |

**Examples:**
```bash
acli jira workitem transition --key "KEY-1" --status "Done"
acli jira workitem transition --jql "project = TEAM" --status "In Progress"
```

### workitem assign

Assign work items to users.

```
acli jira workitem assign [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys, comma-separated |
| `--jql` | | JQL query targeting items |
| `--filter` | | Filter ID |
| `--assignee` | `-a` | Assignee (email, account ID, `@me`, `default`) |
| `--remove-assignee` | | Remove assignee |
| `--from-file` | `-f` | Read work item keys from file |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |
| `--yes` | `-y` | Skip confirmation |

**Examples:**
```bash
acli jira workitem assign --key "KEY-1" --assignee "@me"
acli jira workitem assign --jql "project = TEAM" --assignee "user@atlassian.com"
acli jira workitem assign --from-file "issues.txt" --remove-assignee --json
```

### workitem delete

Delete one or more work items.

```
acli jira workitem delete [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys, comma-separated |
| `--jql` | | JQL query targeting items |
| `--filter` | | Filter ID |
| `--from-file` | `-f` | Read keys from file |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |
| `--yes` | `-y` | Skip confirmation |

**Examples:**
```bash
acli jira workitem delete --key "KEY-1,KEY-2"
acli jira workitem delete --jql "project = TEAM"
acli jira workitem delete --from-file "issues.txt" --yes
```

### workitem clone

Duplicate work items.

```
acli jira workitem clone [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys to clone |
| `--jql` | | JQL query targeting items |
| `--filter` | | Filter ID |
| `--to-project` | | Target project key |
| `--to-site` | | Target site (defaults to current) |
| `--from-file` | `-f` | Read keys from file |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |
| `--yes` | `-y` | Skip confirmation |

**Examples:**
```bash
acli jira workitem clone --key "KEY-1,KEY-2" --to-project "TEAM"
```

### workitem archive / unarchive

Archive or restore work items.

```
acli jira workitem archive [flags]
acli jira workitem unarchive [flags]
```

Both support: `--key` (`-k`), `--jql`, `--filter`, `--from-file` (`-f`), `--ignore-errors`, `--json`, `--yes` (`-y`).

Note: `unarchive` does not support `--jql` or `--filter` -- only `--key` and `--from-file`.

**Examples:**
```bash
acli jira workitem archive --key "KEY-1,KEY-2"
acli jira workitem archive --jql "project = TEAM"
acli jira workitem unarchive --key "KEY-1,KEY-2"
```

### workitem create-bulk

Bulk create Jira issues from JSON or CSV.

```
acli jira workitem create-bulk [flags]
```

| Flag | Description |
|---|---|
| `--from-json` | Read issues from JSON file |
| `--from-csv` | Read issues from CSV (columns: summary, projectKey, issueType, description, label, parentIssueId, assignee) |
| `--generate-json` | Print example JSON structure |
| `--ignore-errors` | Continue on errors |
| `--yes` | Skip confirmation |

**Examples:**
```bash
acli jira workitem create-bulk --from-csv issues.csv
acli jira workitem create-bulk --from-json issues.json
acli jira workitem create-bulk --generate-json
```

### workitem comment

Subcommands: `create`, `delete`, `list`, `update`, `visibility`

**comment create:**

| Flag | Short | Description |
|---|---|---|
| `--key` | `-k` | Work item keys |
| `--jql` | | JQL query |
| `--filter` | | Filter ID |
| `--body` | `-b` | Comment body (plain text or ADF) |
| `--body-file` | `-F` | Read body from file |
| `--editor` | | Open text editor |
| `--edit-last` | `-e` | Edit the last comment from same author |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |

**Examples:**
```bash
acli jira workitem comment create --key "KEY-1" --body "This is a comment"
acli jira workitem comment create --jql "project = TEAM" --body-file "comment.txt"
```

**comment list:**

| Flag | Description |
|---|---|
| `--key` | Work item key |
| `--limit` | Max comments per page (default 50) |
| `--order` | Sort by `created` or `updated` (default `+created`) |
| `--paginate` | Fetch all pages (`--limit` is ignored) |
| `--json` | JSON output |

```bash
acli jira workitem comment list --key KEY-123
acli jira workitem comment list --key KEY-123 --order "-updated" --paginate --json
```

**comment update:**

| Flag | Short | Description |
|---|---|---|
| `--key` | | Work item key |
| `--id` | | Comment ID |
| `--body` | `-b` | New comment text |
| `--body-file` | `-F` | Read plain-text body from file |
| `--body-adf` | | Read body from an ADF JSON file |
| `--visibility-role` | | Restrict the comment to a project role |
| `--visibility-group` | | Restrict the comment to a group |
| `--notify` | | Notify users about the change |

```bash
acli jira workitem comment update --key KEY-123 --id 10001 --body "Updated comment"
acli jira workitem comment update --key KEY-123 --id 10001 --body "Internal note" --visibility-role "Administrators"
```

**comment delete:**

Flags: `--key` (work item key), `--id` (comment ID).

```bash
acli jira workitem comment delete --key KEY-123 --id 10001
```

**comment visibility:**

Get available roles and groups for restricting comment visibility.

| Flag | Description |
|---|---|
| `--role` | Get project roles for comment visibility |
| `--group` | List available groups for comment visibility |
| `--project` | Project key (required when using `--role`) |

```bash
acli jira workitem comment visibility --role --project PROJ-123
acli jira workitem comment visibility --group
```

### workitem link

Subcommands: `create`, `delete`, `list`, `type`

**link create:**

| Flag | Description |
|---|---|
| `--out` | Outward work item ID |
| `--in` | Inward work item ID |
| `--type` | Link type (e.g., "Blocks") -- uses outward descriptions |
| `--from-json` | Read link mappings from JSON |
| `--from-csv` | Read from CSV (columns: outward ID, inward ID, link type) |
| `--generate-json` | Print example JSON |
| `--ignore-errors` | Continue on errors |
| `--yes` | Skip confirmation |

**Examples:**
```bash
acli jira workitem link create --out KEY-123 --in KEY-456 --type Blocks
acli jira workitem link create --from-json links.json
```

**link delete:**

| Flag | Description |
|---|---|
| `--id` | Link IDs to delete |
| `--from-json` | Read link IDs from JSON |
| `--from-csv` | Read link IDs from CSV |
| `--ignore-errors` | Continue on errors |
| `--yes` | Skip confirmation |

```bash
acli jira workitem link delete --id 10001
acli jira workitem link delete --from-csv links.csv
```

Get link IDs from `link list --json`.

**link list:**
```bash
acli jira workitem link list --key KEY-123
acli jira workitem link list --key KEY-123 --json
```

**link type** (supports `--json`):
```bash
acli jira workitem link type
```

### workitem attachment

Subcommands: `list` (`--key`, `--json`), `delete` (`--id`, the attachment ID)

```bash
acli jira workitem attachment list --key KEY-123 --json
acli jira workitem attachment delete --id 10001
```

### workitem list-watchers / watcher remove

```bash
acli jira workitem list-watchers --key KEY-123 --json
acli jira workitem watcher remove --key KEY-123 --user 5b10ac8d82e05b22cc7d4ef5
```

`watcher remove --user` takes an account ID, not an email.

---

## project

### project create

```
acli jira project create [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--from-project` | `-f` | Clone from existing project (company-managed only) |
| `--key` | `-k` | New project key |
| `--name` | `-n` | New project name |
| `--description` | `-d` | Project description |
| `--lead-email` | `-l` | Lead user email |
| `--url` | `-u` | Project URL |
| `--from-json` | `-j` | Read from JSON file |
| `--generate-json` | `-g` | Generate example JSON |

**Examples:**
```bash
acli jira project create --from-project "TEAM" --key "NEWTEAM" --name "New Project"
acli jira project create --from-json "project.json"
```

### project list

```
acli jira project list [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--limit` | `-l` | Max projects (default 30) |
| `--paginate` | | Fetch all pages |
| `--recent` | | Last 20 recently viewed |
| `--json` | | JSON output |

### project view

```
acli jira project view [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--key` | | Project key |
| `--json` | `-j` | JSON output |

### project update

```
acli jira project update [flags]
```

`--project-key` selects the project. `--key` sets a **new** key, so never pass the current key
there.

| Flag | Short | Description |
|---|---|---|
| `--project-key` | `-p` | Key of the project to update |
| `--key` | `-k` | New project key |
| `--name` | `-n` | New name |
| `--description` | `-d` | New description |
| `--lead-email` | `-l` | New lead user email |
| `--url` | `-u` | New project URL |
| `--from-json` | `-j` | Read updated details from JSON |
| `--generate-json` | `-g` | Generate example JSON |

**Examples:**
```bash
acli jira project update --project-key "TEAM" --name "New Name"
acli jira project update --project-key "TEAM1" --key "TEAM" --name "New Name"
acli jira project update --project-key "TEAM" --from-json "project.json"
```

### project archive / delete / restore

```bash
acli jira project archive --key "TEAM"
acli jira project delete --key "TEAM"
acli jira project restore --key "TEAM"
```

---

## board

### board create

```
acli jira board create [flags]
```

| Flag | Description |
|---|---|
| `--name` | Board name (max 255 chars) |
| `--type` | `scrum` or `kanban` |
| `--filter-id` | Filter ID the user has permission to view |
| `--location-type` | `project` or `user` |
| `--project` | Project key (required if location-type is `project`) |
| `--json` | JSON output |

**Examples:**
```bash
acli jira board create --name "My Scrum Board" --type "scrum" --filter-id 10040 --location-type "project" --project "TEST"
```

### board search

```
acli jira board search [flags]
```

| Flag | Description |
|---|---|
| `--name` | Partial name match |
| `--project` | Filter by project key |
| `--type` | `scrum`, `kanban`, or `simple` |
| `--filter` | Filter ID |
| `--limit` | Max boards (default 50) |
| `--paginate` | Fetch all pages |
| `--order-by` | Sort: `name`, `-name`, `+name` |
| `--private` | Include private boards |
| `--json` | JSON output |
| `--csv` | CSV output |

### board view

```bash
acli jira board view --id 5
acli jira board view --id 5 --json
```

### board list-projects / list-sprints

Both take `--id` (board ID), `--limit` (default 50), `--paginate`, `--json`, `--csv`.
`list-sprints` also takes `--state` (`future`, `active`, `closed`, comma-separated).

```bash
acli jira board list-projects --id 5
acli jira board list-sprints --id 5 --state active
acli jira board list-sprints --id 5 --paginate --csv
```

### board delete

Delete one or more Jira boards.

```
acli jira board delete [flags]
```

| Flag | Description |
|---|---|
| `--id` | Comma-separated list of board IDs to delete (required) |
| `--yes` | Skip confirmation prompt |

**Examples:**
```bash
acli jira board delete --id 123
acli jira board delete --id 123,456,789
acli jira board delete --id 123 --yes
```

---

## sprint

### sprint create

```
acli jira sprint create [flags]
```

| Flag | Description |
|---|---|
| `--name` | Sprint name (required) |
| `--board` | Board ID (required) |
| `--start` | Start date (ISO 8601) |
| `--end` | End date (ISO 8601) |
| `--goal` | Sprint goal text |
| `--json` | JSON output |

**Examples:**
```bash
acli jira sprint create --name "Sprint 2" --board 5 --start 2025-01-01 --end 2025-01-14
acli jira sprint create --name "Release Planning" --board 10 --goal "Prepare for Q1 release"
```

### sprint update

```
acli jira sprint update [flags]
```

| Flag | Description |
|---|---|
| `--id` | Sprint ID (required) |
| `--name` | New sprint name |
| `--goal` | Sprint goal text |
| `--start` | Start date (ISO 8601) |
| `--end` | End date (ISO 8601) |
| `--state` | Sprint state: `future`, `active`, `closed` |
| `--complete-date` | Sprint complete date (ISO 8601) |
| `--board` | Board ID where the sprint belongs |
| `--json` | JSON output |

**Examples:**
```bash
acli jira sprint update --id 37 --name "Sprint 1 - Final"
acli jira sprint update --id 37 --state closed
acli jira sprint update --id 37 --start "2025-01-01" --end "2025-01-14"
```

### sprint view

```
acli jira sprint view [flags]
```

| Flag | Description |
|---|---|
| `--id` | Sprint ID (required) |
| `--json` | JSON output |

**Examples:**
```bash
acli jira sprint view --id 123
acli jira sprint view --id 123 --json
```

### sprint delete

```
acli jira sprint delete [flags]
```

| Flag | Description |
|---|---|
| `--id` | Sprint ID(s), comma-separated (required) |
| `--yes` | Skip confirmation |

**Examples:**
```bash
acli jira sprint delete --id 37
acli jira sprint delete --id 37,42,55
```

### sprint list-workitems

```
acli jira sprint list-workitems [flags]
```

| Flag | Description |
|---|---|
| `--sprint` | Sprint ID (required) |
| `--board` | Board ID (required) |
| `--jql` | JQL query to filter work items in the sprint |
| `--fields` | Comma-separated fields (default: `key,issuetype,summary,assignee,priority,status`) |
| `--limit` | Max issues per page (default 50) |
| `--paginate` | Fetch all pages |
| `--json` | JSON output |
| `--csv` | CSV output |

**Examples:**
```bash
acli jira sprint list-workitems --sprint 1 --board 6
acli jira sprint list-workitems --sprint 1 --board 6 --jql "assignee = currentUser()" --json
```

---

## filter

### filter search

```
acli jira filter search [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--name` | `-n` | Partial name match (case-insensitive) |
| `--owner` | `-e` | Filter by owner email |
| `--limit` | `-l` | Max filters (default 30) |
| `--paginate` | | Fetch all pages |
| `--json` | | JSON output |
| `--csv` | | CSV output |

### filter list

List the user's own filters or favourites. Distinct from `filter search` (which searches by name across all filters).

```
acli jira filter list [flags]
```

| Flag | Description |
|---|---|
| `--my` | List my filters |
| `--favourite` | List my favourite filters |
| `--json` | JSON output |

**Examples:**
```bash
acli jira filter list --my
acli jira filter list --favourite
```

### filter view

Flags: `--id`, `--json`, `--web` (open the filter's search in the browser).

```bash
acli jira filter view --id 10001
acli jira filter view --id 10001 --json
```

### filter update

| Flag | Description |
|---|---|
| `--id` | Filter ID |
| `--name` | New name |
| `--description` | New description |
| `--jql` | New JQL query |
| `--share-permissions` | JSON array of SharePermission objects (who can see it) |
| `--edit-permissions` | JSON array of SharePermission objects (who can edit it) |
| `--json` | JSON output |

```bash
acli jira filter update --id 10001 --name "Updated Filter Name"
acli jira filter update --id 10001 --jql "project = TEST AND status = Open"
```

### filter add-favourite / change-owner / list-columns / reset-columns

`change-owner` also takes `--from-file` (`-f`, filter IDs), `--ignore-errors`, and `--json`.

```bash
acli jira filter add-favourite --filter-id 10001
acli jira filter change-owner --id 10001,10002 --owner "newowner@example.com"
acli jira filter list-columns --key 10001 --json
acli jira filter reset-columns --id 10001
```

---

## dashboard

### dashboard search

```
acli jira dashboard search [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--name` | `-n` | Partial name match |
| `--owner` | `-e` | Filter by owner email |
| `--limit` | `-l` | Max dashboards (default 30) |
| `--paginate` | | Fetch all pages |
| `--json` | | JSON output |
| `--csv` | | CSV output |

---

## field

### field create

```
acli jira field create [flags]
```

Creates a custom field in Jira.

| Flag | Description |
|---|---|
| `--name` | Field name |
| `--type` | Field type key, e.g. `com.atlassian.jira.plugin.system.customfieldtypes:textfield` |
| `--searcher-key` | Searcher key |
| `--description` | Field description |
| `--json` | JSON output |

```bash
acli jira field create --name "Customer Name" --type "com.atlassian.jira.plugin.system.customfieldtypes:textfield"
```

### field update

Flags: `--id`, `--name`, `--description`, `--searcher-key`, `--from-json`, `--json`.

```bash
acli jira field update --id customfield_10001 --name "New Name"
```

### field delete / restore

`delete` moves a custom field to the trash. `restore` brings it back. Both take `--id`.

```bash
acli jira field delete --id customfield_10001
acli jira field restore --id customfield_10001
```

---

## Deprecated commands

Deprecated since 2026-05-13. acli 1.3.43 still runs them and prints a warning, but they can
be removed in any release. Always use the replacement.

| Deprecated | Use instead |
|---|---|
| `board get --id` | `board view --id` |
| `filter get --id` | `filter view --id` |
| `filter get-columns --key` | `filter list-columns --key` |
| `field cancel-delete --id` | `field restore --id` |
| `workitem watcher list --key` | `workitem list-watchers --key` |
