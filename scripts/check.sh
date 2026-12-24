#!/usr/bin/env bash
# Lint, typecheck and test. CI and the Stop hook both run this.
set -euo pipefail
cd "$(dirname "$0")/.."

# The tests make commits, and a fresh machine has no git identity.
if ! git config user.email >/dev/null; then
  export GIT_CONFIG_COUNT=2
  export GIT_CONFIG_KEY_0=user.name GIT_CONFIG_VALUE_0=ci
  export GIT_CONFIG_KEY_1=user.email GIT_CONFIG_VALUE_1=ci@example.com
fi

[ -d node_modules ] || npm ci
npm run lint
npm run typecheck
npm test
npm run test:shell
