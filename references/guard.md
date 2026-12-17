# Guard Command Reference

`acli guard` holds local tooling for Atlassian Guard. Today it covers Exact Data Match (EDM):
hashing a CSV of sensitive values for upload to Guard Detect, and checking a plaintext value
against a hash from the Guard Detect audit log.

Log in first with `acli guard auth login` (see `auth.md`). acli needs the site salt to hash.

## Safety

Both commands run locally and change nothing in Atlassian, so they are in the safe tier. The
input is sensitive data, though:

- Never print, quote or summarize the input CSV or the plaintext value in the chat.
- `verify --value` puts the plaintext in shell history. Warn the user before running it.
- Uploading the zip to Guard Detect is done by the user in the Atlassian UI, not by acli.

---

## edm hash

Normalize and hash a CSV file locally, then write a zip archive (`schema.json` and
`hashes.csv`) to upload in Atlassian Guard Detect.

```
acli guard edm hash [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--input` | `-i` | Path to the input CSV file |
| `--output` | `-o` | Output zip path (default: `<input_name>_hashed.zip` next to the input) |
| `--dataset` | `-d` | EDM dataset ID |

**Examples:**
```bash
acli guard edm hash --input data.csv
acli guard edm hash --input data.csv --output hashed.zip
```

---

## edm verify

Normalize a plaintext value and compare it to an HMAC-SHA256 hash from the Guard Detect audit
log.

```
acli guard edm verify [flags]
```

| Flag | Short | Description |
|---|---|---|
| `--value` | `-v` | The suspected plaintext value |
| `--hash` | `-x` | The expected HMAC-SHA256 hash (hex) from the audit log |
| `--normalization-version` | `-n` | Normalization version (default `1`) |

**Examples:**
```bash
acli guard edm verify --value "Alice" --hash 3f2a...
```
