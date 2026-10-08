# prompt-dir-bootstrap

A small bash toolkit for creating a `prompts/` directory, building a JSON
manifest, and checking prompt files before they are committed.

## Quick start

From the repository root:

```sh
chmod +x bin/prompts-init bin/prompts-lint bin/prompts-manifest
bin/prompts-init --dir prompts
```

The first run writes a starter file and a manifest:

```text
wrote prompts/sqlite-backups.prompt.md
wrote prompts/manifest.json
next: /repo/bin/prompts-lint prompts
```

## Commands and flags

| Command | Flag | Default | Purpose |
| --- | --- | --- | --- |
| `bin/prompts-init` | `--dir DIR` | `prompts` | Directory to scaffold |
| `bin/prompts-init` | `--force` | off | Replace the starter prompt |
| `bin/prompts-lint` | `DIR` | `prompts` | Check prompt names and sections |
| `bin/prompts-manifest` | `DIR` | `prompts` | Print a JSON manifest to stdout |

The scripts also read `PROMPTS_DIR` when no directory argument is given:

```sh
PROMPTS_DIR=notes/prompts bin/prompts-lint
```

## Prompt file shape

A prompt file must use a lowercase hyphenated name and end in
`.prompt.md`. The linter expects a level-one heading plus `## Context`
and `## Task` sections. A file named `sqlite-backups.prompt.md` is
created by the initializer so the checks have something concrete to
read.

## Exit codes

| Code | Meaning |
| --- | --- |
| `0` | Command finished without lint errors |
| `1` | Lint errors, missing directory, or bad command-line usage |

## Sample manifest

Running the manifest command prints compact JSON:

```sh
bin/prompts-manifest prompts
```

```json
{"generated_by":"prompts-manifest","prompts":[{"file":"sqlite-backups.prompt.md","bytes":281,"lines":12,"sha256":"..."}]}
```

## Development checks

```sh
bash -n bin/prompts-init bin/prompts-lint bin/prompts-manifest lib/prompts_common.sh
shellcheck -S error bin/prompts-init bin/prompts-lint bin/prompts-manifest lib/prompts_common.sh
python3 -c 'import json, tomllib, pathlib; json.load(open("prompts.example.json")); tomllib.load(open("prompts.toml","rb"))'
```

The scripts do not download anything and only use tools normally present
on a small Linux host.
