#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$repo_root"

if [[ ! -f MANIFEST.sha256 ]]; then
  printf 'Missing MANIFEST.sha256\n' >&2
  exit 1
fi

if find skills -type l -print -quit | grep -q .; then
  printf 'Verification failed: symlinks are not allowed under skills/.\n' >&2
  exit 1
fi

sha256sum --check MANIFEST.sha256
printf 'Verified trusted skill manifest.\n'
