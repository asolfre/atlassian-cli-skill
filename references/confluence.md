# Confluence Command Reference

Complete flag reference for all `acli confluence` commands. Organized by entity (page, space, blog),
then by action.

## Table of Contents

- [page](#page) -- view
- [space](#space) -- create, list, view, update, archive, restore
- [blog](#blog) -- create, list, view

---

## page

### page view

View details of a Confluence page.

```
acli confluence page view [flags]
```

| Flag | Description |
|---|---|
| `--id` | Page ID (required) |
| `--body-format` | Body representation: `storage`, `atlas_doc_format`, `view` |
| `--status` | Filter by status (comma-separated: `current`, `draft`, `archived`) |
| `--version` | Specific version number |
| `--get-draft` | Allow returning draft version |
| `--include-labels` | Include page labels |
| `--include-likes` | Include likes/reactions |
| `--include-collaborators` | Include collaborators |
| `--include-direct-children` | Include direct child pages |
| `--include-version` | Include detailed version object |
| `--include-versions` | Include versions list/summary |
| `--include-properties` | Include content properties |
| `--include-operations` | Include allowed operations |
| `--include-webresources` | Include webresources metadata |
| `--include-favorited-by-current-user-status` | Include favorited status |
| `--json` | JSON output |

**Examples:**
```bash
acli confluence page view --id 123456789
acli confluence page view --id 123456789 --json
acli confluence page view --id 123456789 --body-format storage
acli confluence page view --id 123456789 --include-labels --include-version
```

---

## space

### space create

Create a Confluence space.

```
acli confluence space create [flags]
```

| Flag | Description |
|---|---|
| `--key` | Space key (required) |
| `--name` | Space name (required) |
| `--description` | Space description |
| `--alias` | URL-friendly identifier |
| `--private` | Create as private space |
| `--template-key` | Template key to use |
| `--json` | JSON output |

**Examples:**
```bash
acli confluence space create --key SPACEKEY --name "Space Name"
acli confluence space create --key SPACEKEY --name "Space Name" --description "Description" --private
```

### space list

List Confluence spaces.

```
acli confluence space list [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--type` | | Filter by type: `global`, `personal` |
| `--status` | | Filter by status: `current`, `archived` (default: `current`) |
| `--keys` | | Comma-separated space keys to filter |
| `--expand` | | Properties to expand: `description`, `homepage`, `permissions` |
| `--limit` | `-l` | Max spaces (default 50) |
| `--json` | | JSON output |

**Examples:**
```bash
acli confluence space list
acli confluence space list --type personal
acli confluence space list --expand description,homepage
acli confluence space list --json
```

### space view

View details of a Confluence space.

```
acli confluence space view [flags]
```

| Flag | Description |
|---|---|
| `--id` | Space ID (required) |
| `--desc-format` | Description format: `plain`, `view` |
| `--icon` | Include the space icon |
| `--labels` | Include associated labels |
| `--operations` | Include allowed operations |
| `--permissions` | Include space permissions |
| `--properties` | Include space properties |
| `--role-assignments` | Include role assignments (EAP sites only) |
| `--include-all` | Include all additional details |
| `--json` | JSON output |

**Examples:**
```bash
acli confluence space view --id 123456
acli confluence space view --id 123456 --include-all --json
acli confluence space view --id 123456 --icon --labels
```

### space update

Update a Confluence space.

```
acli confluence space update [flags]
```

| Flag | Description |
|---|---|
| `--key` | Space key (required) |
| `--name` | New name |
| `--description` | New description |
| `--status` | New status |
| `--type` | New type |
| `--json` | JSON output |

**Examples:**
```bash
acli confluence space update --key SPACEKEY --name "New Team Space Name"
acli confluence space update --key SPACEKEY --description "Updated description"
```

### space archive

Archive a Confluence space. Supports `--json`.

```
acli confluence space archive --key SPACEKEY
```

### space restore

Restore a Confluence space from trash or archive. Supports `--json`.

```
acli confluence space restore --key SPACEKEY
```

---

## blog

### blog create

Create a new Confluence blog post.

```
acli confluence blog create [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--space-id` | | Space ID (required unless using `--from-json`) |
| `--title` | | Blog post title |
| `--body` | | Content in Confluence storage format (XHTML) |
| `--from-file` | | Read content from file (plain text or HTML) |
| `--from-json` | | Read full payload from JSON file |
| `--generate-json` | | Generate example JSON structure |
| `--status` | | `current` (published) or `draft` (default: `current`) |
| `--private` | | Create as private |
| `--created-at` | | ISO 8601 timestamp |
| `--json` | `-j` | JSON output |

**Examples:**
```bash
acli confluence blog create --space-id 12345 --title "Release Notes" --body "<p>Content here</p>"
acli confluence blog create --space-id 12345 --title "Draft Post" --status draft --body "<p>WIP</p>"
acli confluence blog create --space-id 12345 --title "From File" --from-file ./blog.html
acli confluence blog create --from-json ./blog_payload.json
```

### blog list

List Confluence blog posts.

```
acli confluence blog list [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--space-id` | | Filter by space ID(s), comma-separated |
| `--id` | | Filter by blog post IDs, comma-separated |
| `--title` | | Filter by title |
| `--status` | | Filter by status: `current`, `deleted`, `trashed` |
| `--body-format` | | Body representation: `storage`, `atlas_doc_format` |
| `--sort` | | Sort order |
| `--limit` | `-l` | Max blog posts (default 25) |
| `--cursor` | | Pagination cursor from previous response |
| `--json` | `-j` | JSON output |
| `--csv` | | CSV output |

**Examples:**
```bash
acli confluence blog list --space-id 12345
acli confluence blog list --space-id 12345 --title "Release Notes"
acli confluence blog list --space-id 12345 --body-format storage -l 10
```

### blog view

View details of a Confluence blog post.

```
acli confluence blog view [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--id` | | Blog post ID |
| `--body-format` | | Body representation: `view` (default), `storage`, `atlas_doc_format` |
| `--include` | | Comma-separated: `labels`, `properties`, `operations`, `likes`, `versions`, `version`, `favorited`, `webresources`, `collaborators`, or `all` |
| `--status` | | `current` (default), `trashed`, `deleted`, `historical`, `draft` |
| `--version` | | Retrieve a previously published version number |
| `--draft` | | Retrieve the draft version |
| `--json` | `-j` | JSON output |

**Examples:**
```bash
acli confluence blog view --id 98765
acli confluence blog view --id 98765 --body-format storage --json
acli confluence blog view --id 98765 --include labels,properties
```
