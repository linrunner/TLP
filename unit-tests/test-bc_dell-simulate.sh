#!/bin/sh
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

export bdrv="X_SIMULATE_BC_PLUGIN=dell"
# shellcheck disable=SC2154
echo "        # ${gtim} ${bdrv}" 1>&2
run_clitest "$spath/charge-thresholds_dell" "" "$1"

# reset test machine to configured thresholds
# shellcheck disable=SC2086
sudo tlp setcharge BAT0 -- ${gtim} > /dev/null 2>&1

print_report
reset_threshold_trap
