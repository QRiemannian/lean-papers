#!/usr/bin/env bash
# tools/k-run.sh — the per-unit gate loop (step K), as a committed script.
#
#   bash tools/k-run.sh <Unit/Path> [<Unit/Path> ...]      e.g.  bash tools/k-run.sh RootAtlas/Parabolic RootAtlas/Surds
#
# For each unit, on the tree as committed: `bash tools/check.sh --unit <Unit/Path>`, its output to
# <logdir>/<Unit.Path>.out, and one summary line to <logdir>/summary.txt and to stdout:
#   <unit> exit=<rc> verdict=<PASS|FAIL|?> start=<utc> end=<utc> head=<short sha> manifest=<path>
# <logdir> is $K_RUN_LOG, or a fresh folder under ${TMPDIR:-/tmp}; it is printed first.
#
# It SOURCES tools/env.sh before the first unit and prints the comparison tool's sandbox variable. On macOS that is
# the shim scripts/fake-landrun.sh, which does NOT sandbox — the standing flag; the line is printed so every run
# shows which one it used. Without that variable (and with no `landrun` on PATH) check.sh reads the comparison arm
# as "SKIPPED with units present" and the verdict is FAIL with five of six arms passing: the 2026-11-23T17:08Z
# specimen (four manifests unit-RootAtlas.*-2026112317{08,09}*Z.json, kept as its record). K_RUN_SKIP_ENV=1 leaves
# the environment file unsourced — for the known-negative test of this script only.
#
# Standing rider (governor sitting 104, UPGRADE-757 item 4): READ THE FIRST UNIT'S MANIFEST BEFORE THE LOOP IS
# LEFT ALONE. The loop stops after the first unit if its verdict is not PASS, unless K_RUN_KEEP_GOING=1.
# The orchestrator runs this at its own hand (RULING-2026-11-23-k-step-and-arm-words §1); no seat is briefed to.
set -u
cd "$(dirname "$0")/.." || exit 9
[ $# -ge 1 ] || { sed -n '2,8p' "$0"; exit 2; }
export PATH="$HOME/.elan/bin:$PATH"
if [ "${K_RUN_SKIP_ENV:-0}" = "1" ]; then
  echo "k-run: tools/env.sh NOT sourced (K_RUN_SKIP_ENV=1 — the known-negative test)"
else
  # shellcheck disable=SC1091
  . tools/env.sh
fi
echo "k-run: COMPARATOR_LANDRUN=${COMPARATOR_LANDRUN:-<unset>}"
LOG="${K_RUN_LOG:-$(mktemp -d "${TMPDIR:-/tmp}/k-run.XXXXXX")}"
mkdir -p "$LOG"; echo "k-run: logs in $LOG"
head="$(git rev-parse --short HEAD 2>/dev/null || echo NOGIT)"
n=0
for u in "$@"; do
  n=$((n+1))
  name="$(printf '%s' "$u" | tr '/' '.')"
  s="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  bash tools/check.sh --unit "$u" > "$LOG/$name.out" 2>&1; rc=$?
  e="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  mline="$(grep -E '^manifest: ' "$LOG/$name.out" | tail -1)"
  manifest="$(printf '%s' "$mline" | sed -E 's/^manifest: ([^ ]+).*/\1/')"
  verdict="$(printf '%s' "$mline" | sed -E 's/.*verdict ([A-Z]+).*/\1/')"
  [ -n "$mline" ] || { manifest="<none>"; verdict="?"; }
  line="$u exit=$rc verdict=$verdict start=$s end=$e head=$head manifest=$manifest"
  echo "$line" | tee -a "$LOG/summary.txt"
  if [ $n -eq 1 ] && [ "$verdict" != "PASS" ] && [ "${K_RUN_KEEP_GOING:-0}" != "1" ]; then
    echo "k-run: the FIRST unit did not PASS — stopped; read $LOG/$name.out (K_RUN_KEEP_GOING=1 runs on)" | tee -a "$LOG/summary.txt"
    exit 1
  fi
done
echo "DONE $(date -u +%Y-%m-%dT%H:%M:%SZ) units=$n" | tee -a "$LOG/summary.txt"
