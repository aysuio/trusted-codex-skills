#!/usr/bin/env bash
set -euo pipefail
umask 077

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
codex_home="${CODEX_HOME:-$HOME/.codex}"
skills_root="$codex_home/skills"
replace=false
available=(codebase-design diagnosing-bugs grill-me handoff grill-with-docs)
selected=()

usage() {
  cat <<'EOF'
Usage: ./scripts/install.sh [--replace] [skill ...]

Installs all trusted skills by default. Pass one or more skill names to install
only those skills. Existing destinations are never overwritten unless
--replace is provided; replaced copies are backed up first.
EOF
}

is_available() {
  local requested="$1" candidate
  for candidate in "${available[@]}"; do
    [[ "$requested" == "$candidate" ]] && return 0
  done
  return 1
}

while (($#)); do
  case "$1" in
    --replace)
      replace=true
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    -*)
      printf 'Unknown option: %s\n' "$1" >&2
      usage >&2
      exit 2
      ;;
    *)
      if ! is_available "$1"; then
        printf 'Unknown skill: %s\n' "$1" >&2
        exit 2
      fi
      selected+=("$1")
      ;;
  esac
  shift
done

if ((${#selected[@]} == 0)); then
  selected=("${available[@]}")
fi

"$repo_root/scripts/verify.sh"
install -d -m 700 "$skills_root"

for skill in "${selected[@]}"; do
  if [[ -e "$skills_root/$skill" && "$replace" != true ]]; then
    printf 'Destination exists: %s\nUse --replace to back it up and install the trusted copy.\n' "$skills_root/$skill" >&2
    exit 1
  fi
done

staging="$(mktemp -d "$skills_root/.trusted-codex-skills.XXXXXX")"
cleanup() {
  rm -rf -- "$staging"
}
trap cleanup EXIT

for skill in "${selected[@]}"; do
  cp -a "$repo_root/skills/$skill" "$staging/$skill"
  chmod -R go-rwx "$staging/$skill"
done

backup_root=""
if [[ "$replace" == true ]]; then
  backup_root="$codex_home/skill-backups/trusted-codex-skills-$(date -u +%Y%m%dT%H%M%SZ)"
  install -d -m 700 "$backup_root"
fi

for skill in "${selected[@]}"; do
  destination="$skills_root/$skill"
  if [[ -e "$destination" ]]; then
    mv "$destination" "$backup_root/$skill"
  fi
  mv "$staging/$skill" "$destination"
  printf 'Installed %s\n' "$destination"
done

if [[ -n "$backup_root" ]]; then
  printf 'Previous copies backed up to %s\n' "$backup_root"
fi
