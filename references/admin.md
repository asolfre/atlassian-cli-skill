# Admin Command Reference

Complete flag reference for `acli admin` commands. These manage organization-level resources
and require a separate API key (not the same as Jira/Confluence API tokens).

See `auth.md` for admin authentication setup.

None of the `acli admin user` commands has a `--yes` flag, and their help doesn't say whether
they ask for confirmation. Assume they act immediately: show the command and the affected
accounts, and get explicit confirmation from the user before running `deactivate` or `delete`.

## Table of Contents

- [user activate](#user-activate) -- Reactivate deactivated users
- [user deactivate](#user-deactivate) -- Deactivate users (reversible)
- [user delete](#user-delete) -- Permanently delete managed accounts
- [user cancel-delete](#user-cancel-delete) -- Cancel a pending account deletion

---

## user activate

Activate (reactivate) one or more users.

```
acli admin user activate [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--email` | `-e` | Comma-separated list of emails |
| `--id` | | Comma-separated list of Atlassian account IDs |
| `--from-file` | `-f` | Read emails or account IDs from file |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |

**Examples:**
```bash
acli admin user activate --email john@example.com,anna@example.com
acli admin user activate --id abcd,123
acli admin user activate --from-file listofmails.txt
```

---

## user deactivate

Deactivate one or more users. This prevents them from accessing Atlassian products but
preserves their data. Deactivation is reversible via `activate`.

```
acli admin user deactivate [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--email` | `-e` | Comma-separated list of emails |
| `--id` | | Comma-separated list of Atlassian account IDs |
| `--from-file` | `-f` | Read emails or account IDs from file |
| `--ignore-errors` | | Continue on errors |
| `--json` | | JSON output |

**Examples:**
```bash
acli admin user deactivate --email john@example.com,anna@example.com
acli admin user deactivate --id abcd123
acli admin user deactivate --from-file listofmails.txt
```

---

## user delete

Permanently delete a managed account from Atlassian Administration. This action is
**irreversible** once the grace period expires. Use `cancel-delete` to stop a pending deletion.

```
acli admin user delete [flags]
```

| Flag | Description |
|---|---|
| `--email` | Comma-separated list of emails |
| `--id` | Comma-separated list of Atlassian account IDs |
| `--from-file` | Read emails or account IDs from file |
| `--ignore-errors` | Continue on errors |
| `--json` | JSON output |

**Examples:**
```bash
acli admin user delete --email user@example.com
acli admin user delete --id 721217379117310973
acli admin user delete --from-file listofmails.txt
```

---

## user cancel-delete

Cancel the deletion of a managed account that is pending removal.

```
acli admin user cancel-delete [flags]
```

| Flag | Description |
|---|---|
| `--email` | Comma-separated list of emails |
| `--id` | Comma-separated list of Atlassian account IDs |
| `--from-file` | Read emails or account IDs from file |
| `--ignore-errors` | Continue on errors |
| `--json` | JSON output |

**Examples:**
```bash
acli admin user cancel-delete --email user@example.com
acli admin user cancel-delete --id 721217379117310973
acli admin user cancel-delete --from-file listofmails.txt
```
