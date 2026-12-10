#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
  printf 'Usage: %s LOG_DIRECTORY [nanoda|lean]\n' "$0" >&2
  exit 2
fi
output=$(realpath -m "$1")
case ${2:-nanoda} in
  nanoda) config=comparators/comparator.json ;;
  lean) config=comparators/comparator-lean.json ;;
  *) printf 'Expected nanoda or lean\n' >&2; exit 2 ;;
esac
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
mkdir -p -- "$output"

cpus=${COMPARATOR_CPUS:-$(python3 -c 'import os; print(",".join(map(str, sorted(os.sched_getaffinity(0))[:2])))')}
status_file=$output/status.tsv
if [[ -e $status_file ]]; then
  printf 'Use a fresh log directory: %s\n' "$output" >&2
  exit 2
fi
printf 'check\texit\telapsed_seconds\n' > "$status_file"

lean_version=$(lean --version)
[[ $(uname -s) == Linux && $lean_version == *'version 4.35.0,'* &&
   $lean_version == *'commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,'* ]] || {
  printf 'Expected Linux and the pinned Lean 4.35.0 compiler\n' >&2
  exit 2
}
{
  printf '%s\n' "$lean_version"
  printf 'snapshot %s\n' "$(python3 -c 'import json; print(json.load(open("verification/source.json"))["mathematical_source_sha256"])')"
  printf 'Linux %s\n' "$(uname -m)"
  printf 'CPU affinity %s\n' "$cpus"
  printf 'configuration %s\n' "$config"
  bwrap --version
  sha256sum lean-toolchain lake-manifest.json "$config" comparators/{Challenge,Solution}.lean
} > "$output/context.log"

run() {
  local name=$1 start=$SECONDS rc=0
  shift
  {
    printf 'Command:'
    printf ' %q' "$@"
    printf '\n'
    "$@" || rc=$?
    printf 'Exit status: %s\n' "$rc"
  } > "$output/$name.log" 2>&1
  printf '%s\t%s\t%s\n' "$name" "$rc" "$((SECONDS - start))" >> "$status_file"
  return "$rc"
}

check_pins() {
  python3 verification/check.py
}

# Resolve the exact public dependencies before entering the sandbox.
manifest_before=$(sha256sum lake-manifest.json)
[[ ! -L .lake && ! -L .lake/packages && ! -L .lake/build ]]
run sandbox taskset -c "$cpus" bwrap --unshare-all --ro-bind / / -- /usr/bin/true
run resolve taskset -c "$cpus" lake --no-cache resolve-deps
run dependency-pins check_pins
[[ $(sha256sum lake-manifest.json) == "$manifest_before" ]]

failed=0
comparator=(lake comparator --config "$config")
if [[ ! -d /run/user ]]; then
  # Provide the mount point expected by the pinned Lake sandbox on minimal hosts.
  # Lake still launches its own Bubblewrap sandbox for every checked command.
  run_tmp=$(mktemp -d "$output/comparator-tmp.XXXXXXXX")
  trap 'rmdir -- "$run_tmp"' EXIT
  comparator=(bwrap --ro-bind / / --proc /proc --dev-bind /dev /dev
    --tmpfs /run --dir /run/user --bind "$PWD/.lake" "$PWD/.lake"
    --bind "$run_tmp" "$run_tmp" --setenv TMPDIR "$run_tmp" -- "${comparator[@]}")
fi
run comparator taskset -c "$cpus" timeout "${COMPARATOR_TIMEOUT:-75m}" \
  "${comparator[@]}" || failed=1
run project-build taskset -c "$cpus" lake --no-cache --no-ansi build || failed=1
run solution-build taskset -c "$cpus" lake --no-cache --no-ansi build Solution || failed=1
run solution-axioms taskset -c "$cpus" lake --no-cache env lean verification/Check.lean || failed=1
run paper-axioms taskset -c "$cpus" lake --no-cache env lean verification/PaperAudit.lean || failed=1
if ! run axiom-policy python3 - "$output" <<'PY'; then
import re
import sys
from pathlib import Path

allowed = {'propext', 'Quot.sound', 'Classical.choice'}
solution_names = {f'PainleveComparator.{name}' for name in
                  ('theorem1_2', 'theorem1_4', 'theorem1_5', 'corollary1_8', 'theorem3_1')}
pattern = r"^'([^']+)' depends on axioms:\s*\[([^\]]*)\]"
for filename, expected in [('solution-axioms.log', 5), ('paper-axioms.log', 150)]:
    log = (Path(sys.argv[1]) / filename).read_text()
    rows = re.findall(pattern, log, re.MULTILINE)
    names = {name for name, _ in rows}
    if len(rows) != expected or len(names) != expected:
        raise SystemExit(f'{filename}: expected {expected} distinct axiom reports, got {len(names)}')
    if filename == 'solution-axioms.log' and names != solution_names:
        raise SystemExit(f'{filename}: the comparison targets differ from the axiom targets')
    for name, report in rows:
        axioms = {x.strip() for x in report.split(',') if x.strip()}
        if not axioms <= allowed:
            raise SystemExit(f'{name}: unexpected axioms {sorted(axioms - allowed)}')
    print(f'{filename}: {expected} declarations use only permitted axioms')
PY
  failed=1
fi
run final-pins check_pins || failed=1
[[ $(sha256sum lake-manifest.json) == "$manifest_before" ]] || failed=1
exit "$failed"
