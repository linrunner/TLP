#!/bin/sh
# Note: the simulation is intended to run on a ThinkPad, which has a superset
# of all battery care features
readonly TESTLIB="test-func"
spath="${0%/*}"
# shellcheck disable=SC1090
. "$spath/$TESTLIB" || {
    printf "Error: missing library %s\n" "$spath/$TESTLIB" 1>&2
    exit 70
}

cache_root_cred
set_threshold_trap
start_report

for sim in asus huawei lenovo-legacy lg macbook msi samsung sony system76 toshiba; do
    # shellcheck disable=SC2154
    echo "        # ${gtim}" 1>&2
    run_clitest "$spath/charge-thresholds_${sim}-simulate"
done

"$spath/test-bc_cros-ec-all-simulate.sh"
"$spath/test-bc_dell-simulate.sh"
"$spath/test-bc_lenovo-simulate.sh"
"$spath/test-bc_tuxedo-simulate.sh"
"$spath/test-bc_uniwill-simulate.sh"
"$spath/test-bc_wilco-ec-simulate.sh"

print_report
reset_threshold_trap
