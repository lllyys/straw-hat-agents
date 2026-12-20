#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

CORE_FILE="$ROOT_DIR/AGENTS.core.md"
ADAPTER_FILE="$ROOT_DIR/adapters/t3-code.md"
TEMPLATE_FILE="$ROOT_DIR/AGENTS.template.md"
MAX_BYTES=22000

T3_PRIMITIVE_REGEX='t3_thread_[a-z_]*|t3_environment_[a-z_]*|t3_pending_request|t3-thread://|\bdelegate_task\b|\btask_status\b|\btask_cancel\b|\bschedule_task\b|\bpendingBackgroundTasks\b|\binteractionMode\b|\btimeoutMs\b|\blatestRunId\b|\bworkState\b|\bfreshContext\b|\bisolation\b|\bmessageId\b|\bmainThreadId\b|\bnamiThreadId\b|acp-mcp-call|\borchestrator_capabilities\b|\bparentThreadId\b|\bchildThreadId\b|\bsettledAt\b|\bincludeSubagents\b'

CREW_MEMBERS=(nami zoro sanji robin jinbe usopp chopper brook)

usage() {
  echo "Usage: $0 [--write | --check]" >&2
  exit 2
}

compose_to_stdout() {
  cat "$CORE_FILE"
  printf '\n'
  cat "$ADAPTER_FILE"
  printf '\n<!-- Composed from AGENTS.core.md + adapters/t3-code.md via scripts/compose-agents.sh -->\n'
}

do_write() {
  local tmp
  tmp="$(mktemp)"
  trap 'rm -f "${tmp:-}"' EXIT
  compose_to_stdout > "$tmp"
  chmod 644 "$tmp"
  mv "$tmp" "$TEMPLATE_FILE"
  local bytes
  bytes="$(wc -c < "$TEMPLATE_FILE" | tr -d ' ')"
  echo "Wrote $TEMPLATE_FILE ($bytes bytes)"
}

do_check() {
  local failed=0
  local tmp
  tmp="$(mktemp)"
  trap 'rm -f "${tmp:-}"' EXIT

  # 1. Verify composed output matches AGENTS.template.md with zero diff
  compose_to_stdout > "$tmp"
  if diff -u "$TEMPLATE_FILE" "$tmp"; then
    echo "[PASS] AGENTS.template.md matches composed AGENTS.core.md + adapters/t3-code.md (0 diff)"
  else
    echo "[FAIL] AGENTS.template.md is out of sync. Run ./scripts/compose-agents.sh --write" >&2
    failed=1
  fi

  # 2. Verify AGENTS.template.md byte size is strictly < 22000 bytes
  local bytes
  bytes="$(wc -c < "$TEMPLATE_FILE" | tr -d ' ')"
  if [ "$bytes" -lt "$MAX_BYTES" ]; then
    echo "[PASS] AGENTS.template.md size is $bytes bytes (< $MAX_BYTES bytes)"
  else
    echo "[FAIL] AGENTS.template.md size is $bytes bytes (must be < $MAX_BYTES bytes)" >&2
    failed=1
  fi

  # 3. Verify AGENTS.core.md and all 8 crew/*.md files have 0 leaked T3 primitives
  local scan_files=("$CORE_FILE")
  for member in "${CREW_MEMBERS[@]}"; do
    local f="$ROOT_DIR/crew/${member}.md"
    if [ ! -f "$f" ]; then
      echo "[FAIL] Missing crew file: $f" >&2
      failed=1
    else
      scan_files+=("$f")
    fi
  done

  if grep -rnE "$T3_PRIMITIVE_REGEX" "${scan_files[@]}"; then
    echo "[FAIL] Leaked T3 primitives detected in AGENTS.core.md or crew/*.md" >&2
    failed=1
  else
    echo "[PASS] 0 leaked T3 primitives in AGENTS.core.md and all 8 crew/*.md files"
  fi

  # 4. Verify all 8 crew members are present in AGENTS.core.md
  local missing_members=()
  for member in "${CREW_MEMBERS[@]}"; do
    if ! grep -qi "crew/${member}.md" "$CORE_FILE"; then
      missing_members+=("$member")
    fi
  done

  if [ "${#missing_members[@]}" -eq 0 ]; then
    echo "[PASS] All 8 crew members present in AGENTS.core.md (${CREW_MEMBERS[*]})"
  else
    echo "[FAIL] Missing crew members in AGENTS.core.md: ${missing_members[*]}" >&2
    failed=1
  fi

  return "$failed"
}

if [ "$#" -ne 1 ]; then
  usage
fi

case "$1" in
  --write)
    do_write
    ;;
  --check)
    do_check
    ;;
  *)
    usage
    ;;
esac
