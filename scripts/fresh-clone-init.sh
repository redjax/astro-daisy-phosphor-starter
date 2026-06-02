#!/usr/bin/env bash
set -euo pipefail

THIS_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
REPO_ROOT=$(realpath -m "${THIS_DIR}/..")
THIS_SCRIPT="${REPO_ROOT}/scripts/fresh-clone-init.sh"

echo
echo "Re-initializing Astro site for development"
echo

if [[ -d "${REPO_ROOT}/.git" ]]; then
  echo "Deleting .git directory"

  rm -rf "${REPO_ROOT}/.git"

  echo "Re-initializing git"
  git init -b main
fi

echo "Init complete. Deleting this script (${THIS_SCRIPT})"
rm "${THIS_SCRIPT}" || exit
