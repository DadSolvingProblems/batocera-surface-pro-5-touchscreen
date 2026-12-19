# Temporary installation and recovery

## Before loading

Back up the existing module, service configuration and preset to separate storage. Keep keyboard or remote access independent of touch. Start with no IPTS daemon or driver running. If `lsmod | grep '^ipts '` or `pidof iptsd` reports an existing instance, stop here and use the existing service’s supported stop procedure first. Do not replace an active module.

Use a root shell on the Surface in the verified extracted folder. Verify the model and Batocera version in System Information. Check the following before continuing.

```sh
uname -m
uname -r
modinfo -F vermagic ./ipts.ko
modinfo -F vermagic mei_me
```

Expect x86_64, 7.2.8 and matching vermagic including SMP, preempt, mod_unload and modversions. Matching text alone cannot confirm matching symbol CRCs. Stop if anything differs or the kernel refuses the module. Never force a load or disable signing checks.

## Live test

Obtain the matching Linux x86_64 [iptsd 3.1.1](https://github.com/linux-surface/iptsd/releases/tag/v3.1.1) executable and [Surface Pro 5 preset](https://github.com/linux-surface/iptsd/blob/v3.1.1/etc/presets/surface-pro-5.conf). Place them in the extracted folder as iptsd and surface-pro-5.conf. Verify their provenance and make the daemon executable. No prior service or rotation script is bundled.

Run each step separately. Stop on errors.

```sh
modprobe mei_me
modprobe uinput
insmod ./ipts.ko
dmesg | tail -40
for node in /sys/class/hidraw/hidraw*; do
    printf '%s  %s\n' "/dev/${node##*/}" "$(readlink -f "$node/device")"
done
```

Find the entry containing 045E:001F under the iTouch controller at 0000:00:16.4. Do not guess the node number. If missing or ambiguous, stop and follow recovery. Replace N below with the number you just identified. Keep this foreground process running while testing.

```sh
IPTSD_CONFIG_FILE="$PWD/surface-pro-5.conf" ./iptsd /dev/hidrawN
```

Check for touchscreen mode. From a second shell on the tested X11 setup, run `DISPLAY=:0 XAUTHORITY=/var/lib/.Xauthority xinput list`. Use the actual virtual touchscreen ID with xinput test. Check real presses and coordinates, all four corners and new buffer errors in dmesg. A listed device alone proves little. The tested clockwise portrait configuration used matrix `0 1 0 -1 0 1 0 0 1` on the virtual touchscreen. Verify orientation before changing any mapping.

## Recovery

Stop the foreground daemon with Ctrl+C. If you loaded this module for the test, run `modprobe -r ipts` after its clients exit. Never force removal. A normal reboot clears a temporary load. If an earlier startup service is enabled, restore its backed-up files and settings before rebooting. For the original Batocera custom setup, disable surface_ipts in system.services if it prevents startup. Use the recovery drive to restore backups if the system is inaccessible. Rebuild for a changed kernel.
