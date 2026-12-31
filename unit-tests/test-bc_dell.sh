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

if ! bat_present BAT0; then
    # shellcheck disable=SC2059
    printf "${ANSI_RED}Error:${ANSI_BLACK} BAT0 does not exist.\n\n"
    report_test "${0##*/}"
    report_line "${ANSI_RED}FAIL:${ANSI_BLACK} not run - BAT0 does not exist"
    print_report
    exit 1
fi

export gtim="NONE"
echo "        # ${gtim} bat=BAT0" 1>&2
run_clitest "$spath/charge-thresholds_dell"

# reset test machine to configured thresholds
# shellcheck disable=SC2086
sudo tlp setcharge BAT0 -- ${gtim} > /dev/null 2>&1

print_report
reset_threshold_trap
