---
name: verify
description: Build the ufactory CLI and run it in a throwaway repository. Use after changing the CLI, the policy or the template.
---

No API key is needed. Don't pass `--apply`: it writes to GitHub.

```bash
[ -d node_modules ] || npm ci
npm run build
cli="$PWD/bin/ufactory.js"
demo="$(mktemp -d "${TMPDIR:-/tmp}/ufactory.XXXXXX")" || exit 1
git init -q "$demo"
node "$cli" --version
node "$cli" init "${demo:?}" --dry-run
node "$cli" init "$demo"
node "$cli" doctor --cwd "$demo"
```

Check each of these and show the output:

- The version matches `package.json`.
- The dry run lists files but leaves `$demo` empty apart from `.git`.
- The real `init` writes the charter to `docs/factory/CHARTER.md`, and running it again
  overwrites nothing.
- `doctor` names what is missing, such as a model key, instead of crashing.

Then run the command you changed. Commands that call a model need a key, so say if you could
only cover them with `npm test`, which uses a mock.
