#!/usr/bin/env bash
# Test script for 04-kring-misc. Run inside the VM: ./test.sh
set -u
cd "$(dirname "$0")"

# Copy all output to test_output.txt so the tutor can read it.
exec > >(tee test_output.txt) 2>&1
echo "run: $(date '+%F %T')  kernel: $(uname -r)  host: $(uname -n)"
echo "kring.c sha256: $(sha256sum kring.c | cut -d' ' -f1)"

MOD=kring
KO=./$MOD.ko
DEV=/dev/$MOD
pass=0
fail=0

ok()  { echo "PASS: $*"; pass=$((pass + 1)); }
skip() { echo "SKIP: $*"; }
# bad <description> <expected> <got>: every failure shows both sides.
bad() {
	echo "FAIL: $1"
	fail=$((fail + 1))
	echo "      expected:"
	sed 's/^/        /' <<<"$2"
	echo "      got:"
	if [ -n "${3:-}" ]; then sed 's/^/        /' <<<"$3"; else echo "        (nothing)"; fi
}
# check <description> <expected> <got>: pass if they are equal.
check() { [ "$2" = "$3" ] && ok "$1" || bad "$1" "$2" "$3"; }

# Kernel log markers, so we only inspect messages from this run.
RUN=$$.$(date +%s)
mark() { echo "$MOD-test: $RUN $1" | sudo tee /dev/kmsg >/dev/null; }
log_since() { sudo dmesg | sed -n "/$MOD-test: $RUN $1\$/,\$p"; }
# What the module logged since a marker, minus timestamps, test markers, and
# the kernel's one-time taint notices (which also carry the "kring: " prefix).
mod_log() {
	log_since "$1" | grep -v -e "$MOD-test: " -e "taints kernel" \
		-e "module verification failed" | sed 's/^\[[^]]*\] //'
}

loaded() { lsmod | grep -q "^$MOD "; }
settle() { udevadm settle 2>/dev/null || sleep 1; }
minor() { awk -v m=$MOD '$2 == m { print $1 }' /proc/misc; }
load() { sudo insmod $KO "$@" 2>&1 && settle; }
unload() { sudo rmmod $MOD 2>&1 && settle; }
# ring <small|big>: run the Python checks and add their results to the totals.
ring() {
	local out p f
	out=$(sudo python3 ring_test.py "$1" 2>&1)
	echo "$out"
	p=$(grep -c '^PASS:' <<<"$out")
	f=$(grep -c '^FAIL:' <<<"$out")
	pass=$((pass + p))
	fail=$((fail + f))
	if grep -q '^Traceback' <<<"$out"; then
		echo "FAIL: ring_test.py stopped early (traceback above)"
		fail=$((fail + 1))
	fi
}
# Nothing may remain after an unload or a failed load.
check_gone() {
	check "$1: no $DEV" "absent" "$([ -e $DEV ] && echo present || echo absent)"
	check "$1: no $MOD in /proc/misc" "" "$(minor)"
}
# load_fails <params...>: insmod must fail with EINVAL and leave nothing behind.
load_fails() {
	local out
	mark "$*"
	if out=$(sudo insmod $KO "$@" 2>&1); then
		bad "$*: insmod fails" "insmod fails: Invalid parameters" "insmod succeeded"
		unload >/dev/null
	elif grep -q "Invalid parameters" <<<"$out"; then
		ok "$*: insmod fails with 'Invalid parameters'"
	else
		bad "$*: insmod fails" "insmod fails: Invalid parameters" "$out"
	fi
	settle
	check_gone "$*"
}

sudo rmmod $MOD 2>/dev/null

echo "== build"
make -s || { echo "build failed"; exit 1; }

echo "== checkpatch"
cpl=""
for c in /lib/modules/$(uname -r)/build/scripts/checkpatch.pl \
	 /usr/src/linux-headers-$(uname -r)/scripts/checkpatch.pl \
	 /usr/src/linux-headers-*/scripts/checkpatch.pl; do
	[ -f "$c" ] && { cpl=$c; break; }
done
if [ -z "$cpl" ]; then
	skip "checkpatch.pl not found in the VM; run it on the host (see README)"
else
	cp_out=$(perl "$cpl" --no-tree -f $MOD.c 2>&1)
	cp_total=$(grep '^total:' <<<"$cp_out" | sed 's/, [0-9]* lines checked//')
	if [ "$cp_total" = "total: 0 errors, 0 warnings" ]; then
		ok "checkpatch clean"
	else
		bad "checkpatch clean" "total: 0 errors, 0 warnings" \
			"$(grep -E '^(ERROR|WARNING|#|total)' <<<"$cp_out")"
	fi
fi

echo "== modinfo"
params=$(modinfo -p $KO 2>&1)
grep -qE '^size:[^ ].*\(uint\)' <<<"$params" && ok "size param is a uint with a description" ||
	bad "size param is a uint with a description" "size:<description> (uint)" "$params"
lic=$(modinfo -F license $KO)
case $lic in
"GPL" | "GPL v2") ok "MODULE_LICENSE is '$lic'" ;;
*) bad "MODULE_LICENSE" "GPL (or GPL v2)" "$lic" ;;
esac

echo "== load (defaults)"
mark t1
out=$(load) || bad "insmod with defaults" "insmod succeeds" "$out"
if ! loaded; then
	echo "module did not load; stopping here"
	echo
	echo "== kernel log for this run"
	mod_log t1
	echo
	echo "Passed: $pass  Failed: $((fail + 1))"
	exit 1
fi
n=$(minor)
[ -n "$n" ] && ok "$MOD listed in /proc/misc (minor $n)" ||
	bad "$MOD listed in /proc/misc" "<minor> $MOD" "$(cat /proc/misc)"
check "$DEV is a char device, major 10, minor $n" "10:$n" \
	"$([ -c $DEV ] && printf '%d:%d' 0x$(stat -c %t $DEV) 0x$(stat -c %T $DEV) || echo missing)"
check "load message" "kring: registered $DEV, minor $n (size=4096)" "$(mod_log t1)"
check "size is 0444 in sysfs" "444" "$(stat -c %a /sys/module/$MOD/parameters/size 2>&1)"

echo "== wrapping at the default size"
ring big

echo "== module refcount (.owner)"
# Prints the refcount after each step of: open, open, fork, parent closes one,
# child exits, parent closes the other.
steps=$(sudo bash -c '
	rc() { local n; read -r n < /sys/module/kring/refcnt; printf "%s " "$n"; }
	exec 3<"$1"; rc
	exec 4<"$1"; rc
	sleep 2 & rc
	exec 3<&-; rc
	wait; rc
	exec 4<&-; rc' bash $DEV 2>&1 | sed 's/ $//')
if [ "$steps" = "1 2 2 2 1 0" ]; then
	ok "refcount across open, open, fork, close, child exit, close: $steps"
else
	bad "refcount across open, open, fork, close, child exit, close" "1 2 2 2 1 0" "$steps"
fi
if [ "${steps%% *}" = 1 ]; then
	sudo bash -c 'exec 3<"$1"; sleep 3' bash $DEV &
	holder=$!
	sleep 1
	out=$(sudo rmmod $MOD 2>&1) &&
		bad "rmmod refused while open" "rmmod: ERROR: Module kring is in use" "rmmod succeeded" ||
		ok "rmmod refused while open"
	wait $holder
else
	# Unloading now would leave an open file pointing into freed code.
	bad "rmmod refused while open" "refcount 1 after one open" "not attempted: refcount is wrong"
fi

echo "== unload"
mark t2
out=$(unload) || bad "rmmod" "rmmod succeeds" "$out"
check "unload message" "kring: unregistered (held 4096 of 4096 bytes, 10000 written)" "$(mod_log t2)"
check_gone "after unload"

echo "== small ring (size=16)"
mark t3
out=$(load size=16) || bad "insmod size=16" "insmod succeeds" "$out"
check "load message" "kring: registered $DEV, minor $(minor) (size=16)" "$(mod_log t3)"
ring small
mark t4
unload >/dev/null
check "unload message (failed writes not counted)" \
	"kring: unregistered (held 16 of 16 bytes, 77 written)" "$(mod_log t4)"

echo "== size limits"
load_fails size=0
grep -q "^$MOD: " <<<"$(mod_log size=0)" && ok "size=0: error logged" ||
	bad "size=0: error logged" "a '$MOD: ...' line" "$(mod_log size=0)"
load_fails size=65537
load_fails size=-1
for s in 1 65536; do
	out=$(load size=$s) && ok "size=$s loads" || bad "size=$s loads" "insmod succeeds" "$out"
	unload >/dev/null
done
check_gone "after the final unload"

echo "== kernel health"
check "no oops, BUG, or WARN in the kernel log" "" \
	"$(log_since t1 | grep -E 'BUG|Oops|WARNING|general protection|KASAN|UBSAN|refcount_t')"

echo
echo "== kernel log for this run"
log_since t1 | sed 's/^\[[^]]*\] //'

echo
echo "Passed: $pass  Failed: $fail"
[ "$fail" -eq 0 ]
