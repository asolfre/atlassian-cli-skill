# Authentication Reference

Complete reference for all `acli` authentication methods. The CLI has multiple auth scopes --
different products use different credentials.

## Table of Contents

- [Overview](#overview) -- Which auth method for which product
- [Global Auth (OAuth)](#global-auth-oauth) -- login, logout, status, switch
- [Jira Auth](#jira-auth) -- API token or OAuth
- [Confluence Auth](#confluence-auth) -- API token or OAuth
- [Admin Auth](#admin-auth) -- API key
- [Rovo Dev Auth](#rovo-dev-auth) -- Scoped API token
- [Guard Auth](#guard-auth) -- Scoped API token
- [Government Cloud](#government-cloud) -- Point acli at Atlassian Government Cloud
- [CI Pipeline Setup](#ci-pipeline-setup) -- Headless/bot authentication

---

## Overview

| Product | Auth command | Methods | Credential type |
|---|---|---|---|
| Global (Jira + Confluence) | `acli auth login` | OAuth | Browser-based |
| Jira | `acli jira auth login` | API token, OAuth | Token piped via stdin, or `--web` |
| Confluence | `acli confluence auth login` | API token, OAuth | Token piped via stdin, or `--web` |
| Admin | `acli admin auth login` | API key | Org admin API key piped via stdin |
| Rovo Dev | `acli rovodev auth login` | Scoped API token | Rovo Dev scoped token |
| Guard | `acli guard auth login` | Scoped API token | Guard token with the "Read EDM salt" scope |

**Check current auth status for any product:**
```bash
acli auth status           # OAuth login for Jira and Confluence only
acli jira auth status      # Jira
acli confluence auth status # Confluence
acli admin auth status     # Admin
acli rovodev auth status   # Rovo Dev
acli guard auth status     # Guard
```

---

## Global Auth (OAuth)

Authenticate globally via OAuth in the browser. This sets auth for Jira and Confluence at once.

### login
```bash
acli auth login
```
Opens your browser to complete OAuth. After selecting a site and accepting, return to the terminal to finish.

### logout
```bash
acli auth logout
```
Logs out of all active OAuth accounts.

### status
```bash
acli auth status
```
Shows the OAuth account used for Jira and Confluence. Admin, Rovo Dev and Guard have their own
logins: check them with `acli admin auth status`, `acli rovodev auth status` and
`acli guard auth status`.

### switch
```bash
# Interactive
acli auth switch

# Switch to specific site
acli auth switch --site mysite.atlassian.net

# Switch to specific email
acli auth switch --email user@atlassian.com

# Both
acli auth switch --site mysite.atlassian.net --email user@atlassian.com
```

| Flag | Short | Description |
|---|---|---|
| `--site` | `-s` | Atlassian site hostname |
| `--email` | `-e` | Atlassian account email |

---

## Jira Auth

Authenticate specifically for Jira. Supports API tokens and OAuth.

### API token login

Generate a token at https://id.atlassian.com/manage-profile/security/api-tokens

```bash
# Pipe token from stdin
echo "<token>" | acli jira auth login --site "mysite.atlassian.net" --email "user@atlassian.com" --token

# Read token from file
acli jira auth login --site "mysite.atlassian.net" --email "user@atlassian.com" --token < token.txt
```

### OAuth login
```bash
acli jira auth login --web
```
Opens browser for site selection and OAuth consent.

### Flags

| Flag | Short | Description |
|---|---|---|
| `--site` | `-s` | Atlassian site hostname (required for token auth) |
| `--email` | `-e` | User email (required for token auth) |
| `--token` | | Read token from stdin |
| `--web` | `-w` | Use OAuth via browser |

### Status / Logout / Switch
```bash
acli jira auth status
acli jira auth logout
acli jira auth switch --site mysite.atlassian.net --email user@atlassian.com
```
`switch` takes `--site` (`-s`) and `--email` (`-e`), or runs interactively without them.

---

## Confluence Auth

Same mechanism as Jira auth, but for Confluence.

### API token login
```bash
echo "<token>" | acli confluence auth login --site "mysite.atlassian.net" --email "user@atlassian.com" --token
acli confluence auth login --site "mysite.atlassian.net" --email "user@atlassian.com" --token < token.txt
```

### OAuth login
```bash
acli confluence auth login --web
```

### Flags
Same as Jira auth: `--site` (`-s`), `--email` (`-e`), `--token`, `--web` (`-w`).

### Status / Logout / Switch
```bash
acli confluence auth status
acli confluence auth logout
acli confluence auth switch --site mysite.atlassian.net --email user@atlassian.com
```

---

## Admin Auth

Admin commands manage organization-level resources (users, etc.). They require an **API key**,
which is different from an API token.

Create an API key at: https://admin.atlassian.com (Organization settings > API keys).

### login
```bash
acli admin auth login --email admin@example.com --token < api-key.txt
echo "<api-key>" | acli admin auth login --email admin@example.com --token
```

| Flag | Short | Description |
|---|---|---|
| `--email` | `-e` | Admin email (required) |
| `--token` | | Read the API key from stdin |

### logout
```bash
acli admin auth logout
```

### status
```bash
acli admin auth status
```

### switch
```bash
acli admin auth switch --org myorgname
```

| Flag | Short | Description |
|---|---|---|
| `--org` | `-o` | Organization of the admin account to switch to |

---

## Rovo Dev Auth

Rovo Dev is Atlassian's AI coding agent (Beta). It uses a **scoped API token** specific to
Rovo Dev, not the standard Jira/Confluence API token.

Create a Rovo Dev scoped token at: https://go.atlassian.com/rovo-dev-api-token

### login
```bash
# Interactive
acli rovodev auth login

# With email and token
acli rovodev auth login --email "user@atlassian.com" --token < token.txt
echo "<token>" | acli rovodev auth login --email "user@atlassian.com" --token
```

| Flag | Short | Description |
|---|---|---|
| `--email` | `-e` | User email |
| `--token` | | Read token from stdin |

### status / logout
```bash
acli rovodev auth status
acli rovodev auth logout
```

### Run
After authenticating, start an interactive Rovo Dev session:
```bash
acli rovodev run
```

---

## Guard Auth

Atlassian Guard commands (`acli guard edm ...`) need a **scoped API token with the "Read EDM
salt" scope**. The token lets acli fetch the site salt used for hashing.

`acli guard --help` does not list `auth`, but the command exists.

```bash
# Interactive
acli guard auth login

# With email and token
acli guard auth login --email "user@atlassian.com" --token < token.txt

acli guard auth status
acli guard auth logout
```

| Flag | Short | Description |
|---|---|---|
| `--email` | `-e` | User email |
| `--token` | | Read token from stdin |

See `guard.md` for the EDM commands.

---

## Government Cloud

For Atlassian Government Cloud sites only. Switch the environment before logging in.

```bash
acli config gov-cloud --status        # Show whether Government Cloud is enabled
acli config gov-cloud --enable        # Enable
acli config gov-cloud --enable=false  # Disable
acli config gov-cloud                 # Interactive
```

---

## CI Pipeline Setup

For CI/CD pipelines where there's no browser, use API token auth with a bot account.

### Install acli in CI
```bash
#!/bin/bash
set -euo pipefail
curl -LO "https://acli.atlassian.com/linux/latest/acli_linux_amd64/acli"
chmod +x ./acli
./acli --help
```

### Authenticate in CI

Store the API token as a secret environment variable (`BOT_API_TOKEN`), then:

```bash
echo "$BOT_API_TOKEN" | ./acli jira auth login --email bot@company.com --site mysite.atlassian.net --token
```

### Bitbucket Pipelines example

```yaml
image: atlassian/default-image:3

pipelines:
  default:
    - step:
        name: 'Install and use Atlassian CLI'
        script:
          - bash install-acli.sh
          - echo "$BOT_API_TOKEN" | ./acli jira auth login --email bot@company.com --site mysite.atlassian.net --token
          - ./acli jira workitem search --jql "project = TEAM" --json
```
