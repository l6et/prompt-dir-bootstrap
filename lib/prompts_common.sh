#!/usr/bin/env bash
# Shared helpers for the prompt directory scripts.

prompts_repo_root() {
  local here
  here=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
  printf '%s\n' "$here"
}

prompts_die() {
  printf 'error: %s\n' "$*" >&2
  exit 1
}

prompts_need_dir() {
  local target=$1
  [ -d "$target" ] || prompts_die "directory not found: $target"
}

prompts_valid_name() {
  local name=$1
  [ -n "$name" ] || return 1
  case "$name" in
    *[!a-z0-9-]*) return 1 ;;
    -*|*-) return 1 ;;
  esac
  [ "${#name}" -ge 2 ]
}
