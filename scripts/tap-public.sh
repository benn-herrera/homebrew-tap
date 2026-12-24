#!/usr/bin/env bash
# Puts this machine back on the published formula: uninstalls ${TAP_FORMULA} if
# installed, removes the scratch tap tap-local.sh made, and reinstalls
# ${TAP_FORMULA} from the public tap benn-herrera/tap. Reads nothing from the
# working tree and writes no files.
#
# Needs brew.
set -euo pipefail

: "${TAP_FORMULA:?TAP_FORMULA is not set: the name of the formula}"
command -v brew >/dev/null || { printf 'tap-public: brew not on PATH\n' >&2; exit 1; }

# `brew list --versions` prints nothing and fails only when ${TAP_FORMULA} is not installed.
if [[ -n "$(brew list --versions "${TAP_FORMULA}" || true)" ]]; then
  brew uninstall "${TAP_FORMULA}"
fi
# `brew tap` lists the installed taps, one per line.
scratch_tap="local/${TAP_FORMULA}-dev"
if grep -qxF "${scratch_tap}" <<<"$(brew tap)"; then
  brew untap "${scratch_tap}"
fi
brew install --formula "benn-herrera/tap/${TAP_FORMULA}" -y
