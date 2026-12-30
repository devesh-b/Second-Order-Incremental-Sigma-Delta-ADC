#!/usr/bin/env bash
# selfcheck.sh: host-side checks of this repository. Needs bash and Python 3 only (no simulator, no container, no PDK).
#
#   tools/selfcheck.sh            run every check on the repository as it is; exit 0 only if all PASS
#   tools/selfcheck.sh --broken   run every check on a deliberately broken input; each one must FAIL,
#                                 and the script exits 0 only if every broken input was caught
#
# Checks:
#   counts    the status counts block in docs/limits_table.md matches the table (tools/count_status.py)
#   paths     every repository path quoted in the documentation exists (tools/check_paths.py)
#   scrub     no process words, private home paths or e-mail addresses anywhere in the tree (tools/scrub_check.py)
#   decks     every SPICE deck under simulations/*/decks/ is listed in its topic README and its .include/.lib targets
#             resolve (tools/deck_check.py)
#   netlists  every block folder in netlists/ that has a README names a .spice netlist, and every .spice file it
#             names exists
#   layout    each top-level folder holds only its own kind of file: design/ only .sch, .sym, xschemrc and README.md;
#             netlists/ only .spice/.sp/.cir/.md; rtl/ only .v/.md; simulations/ only decks and README.md;
#             no .py or .sh outside tools/
# Not checked: that the netlists are connection-equivalent to the xschem schematics (see tools/README.md).
set -uo pipefail
REPO=${REPO:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}
export REPO
PY=${PYTHON:-python3}
TMP=$(mktemp -d "${TMPDIR:-/tmp}/selfcheck.XXXXXX"); trap 'rm -rf "$TMP"' EXIT
MODE=${1:-normal}
fails=0; rows=()

run() {  # name expect(PASS|FAIL) command...
  local name=$1 expect=$2; shift 2
  "$@" > "$TMP/$name.log" 2>&1; local rc=$?
  local got=PASS; [ $rc -ne 0 ] && got=FAIL
  local ok=ok; [ "$got" != "$expect" ] && { ok=WRONG; fails=$((fails + 1)); }
  rows+=("$(printf '%-9s expect %-4s got %-4s %s' "$name" "$expect" "$got" "$ok")")
  [ "$ok" = WRONG ] && { echo "--- $name log (last 15 lines):"; tail -15 "$TMP/$name.log"; }
}

netlist_check() {  # root: each netlists/<block>/ with a README must name a .spice file that exists
  local root=$1 bad=0 d n s
  for d in "$root"/netlists/*/; do
    [ -f "$d/README.md" ] || continue
    n=0
    for s in $(grep -oE '[A-Za-z0-9_./-]+\.spice' "$d/README.md" 2>/dev/null | sort -u); do
      n=$((n + 1))
      if [ -f "$d/$s" ] || [ -f "$root/$s" ]; then echo "ok      ${d#$root/}: $s"
      else echo "MISSING ${d#$root/}: $s"; bad=1; fi
    done
    [ $n -gt 0 ] || { echo "NO NETLIST NAMED in ${d#$root/}README.md"; bad=1; }
  done
  return $bad
}

layout_check() {  # root: every file sits in the folder of its kind (tracked files in a git tree, else every file)
  local root=$1 bad=0 f
  while IFS= read -r f; do
    case "$f" in
      design/README.md|design/xschemrc|design/*.sch|design/*.sym) ;;
      design/*) echo "WRONG KIND in design/: $f"; bad=1 ;;
      netlists/*.spice|netlists/*.sp|netlists/*.cir|netlists/*.md) ;;
      netlists/*) echo "WRONG KIND in netlists/: $f"; bad=1 ;;
      rtl/*.v|rtl/*.md) ;;
      rtl/*) echo "WRONG KIND in rtl/: $f"; bad=1 ;;
      simulations/*/decks/*.cir|simulations/*/decks/*.sp|simulations/*/decks/*.spice|simulations/*README.md) ;;
      simulations/*) echo "WRONG KIND in simulations/: $f"; bad=1 ;;
      tools/*) ;;
      *.py|*.sh) echo "SCRIPT OUTSIDE tools/: $f"; bad=1 ;;
    esac
  done < <(cd "$root" && { git ls-files 2>/dev/null | grep . || find . -path ./.git -prune -o -type f -print | sed 's#^\./##'; })
  [ $bad -eq 0 ] && echo "layout: every file is in the folder of its kind"
  return $bad
}

if [ "$MODE" = "--broken" ]; then
  # counts: a table with one status changed but the counts block left as it was
  sed '/^| <a id="pwr-04"><\/a>PWR-04 |/s/\*\*NOT MET\*\*/**MET**/' "$REPO/docs/limits_table.md" > "$TMP/limits_bad.md"
  run counts FAIL "$PY" "$REPO/tools/count_status.py" "$TMP/limits_bad.md" --check
  # paths: a document that quotes a file that does not exist
  printf 'See `results/no_such_run_2026-01-01/data.txt`.\n' > "$TMP/bad.md"
  run paths FAIL "$PY" "$REPO/tools/check_paths.py" "$TMP/bad.md"
  # scrub: four small trees with one planted hit each; all four must be caught
  run scrub FAIL "$PY" "$REPO/tools/scrub_check.py" --broken
  # netlists: a copy of the netlist READMEs and netlists where one README names a netlist that does not exist
  mkdir -p "$TMP/nrepo"; (cd "$REPO" && cp --parents netlists/*/README.md netlists/*/*.spice "$TMP/nrepo/")
  printf '\nNetlist: `ota1_missing.spice`.\n' >> "$TMP/nrepo/netlists/c1_ota1/README.md"
  run netlists FAIL netlist_check "$TMP/nrepo"
  # decks: a topic with one deck that includes a file that does not exist and one deck its README does not list
  mkdir -p "$TMP/drepo/simulations/t/decks"
  printf '* d\n.lib $PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice tt\n.include ../../../netlists/none.spice\n.end\n' > "$TMP/drepo/simulations/t/decks/a.cir"
  printf '* d\n.end\n' > "$TMP/drepo/simulations/t/decks/b.cir"
  printf 'Decks: `decks/a.cir`\n' > "$TMP/drepo/simulations/t/README.md"
  run decks FAIL "$PY" "$REPO/tools/deck_check.py" "$TMP/drepo"
  # layout: a copy of the tree with a stray netlist planted in design/ (the same copy without it must pass first)
  mkdir -p "$TMP/lrepo"; (cd "$REPO" && git ls-files -z 2>/dev/null | xargs -0 cp --parents -t "$TMP/lrepo" 2>/dev/null \
    || cp -r design netlists rtl simulations tools "$TMP/lrepo/")
  if layout_check "$TMP/lrepo" > "$TMP/layout_clean.log" 2>&1; then
    printf '* stray\n.end\n' > "$TMP/lrepo/design/stray.spice"
    run layout FAIL layout_check "$TMP/lrepo"
  else
    echo "--- layout: the unplanted copy already fails, so the planted FAIL would prove nothing:"; cat "$TMP/layout_clean.log"
    rows+=("$(printf '%-9s expect %-4s got %-4s %s' layout FAIL 'n/a' WRONG)"); fails=$((fails + 1))
  fi
else
  run counts PASS "$PY" "$REPO/tools/count_status.py" "$REPO/docs/limits_table.md" --check
  run paths PASS "$PY" "$REPO/tools/check_paths.py"
  run scrub PASS "$PY" "$REPO/tools/scrub_check.py" "$REPO"
  run netlists PASS netlist_check "$REPO"
  run decks PASS "$PY" "$REPO/tools/deck_check.py" "$REPO"
  run layout PASS layout_check "$REPO"
fi

printf '%s\n' "${rows[@]}"
if [ $fails -eq 0 ]; then echo "SELFCHECK PASS ($MODE)"; else echo "SELFCHECK FAIL ($fails check(s) not as expected, $MODE)"; fi
exit $((fails > 0))
