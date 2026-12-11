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

# shellcheck disable=SC2154
echo "        # ${gtim}" 1>&2
if cat /sys/class/power_supply/BAT1/charge_control_end_threshold > /dev/null 2>&1; then
    run_clitest "$spath/charge-thresholds_thinkpad-BAT1"
elif cat /sys/class/power_supply/BAT0/charge_control_end_threshold > /dev/null 2>&1; then
    run_clitest "$spath/charge-thresholds_thinkpad"
elif cat /sys/devices/platform/smapi/BAT0/stop_charge_thresh > /dev/null 2>&1; then
    run_clitest "$spath/charge-thresholds_thinkpad-legacy"
fi

print_report
reset_threshold_trap
