# kindleFirewallPolicies

Simple script for adding iptables rules and entries to `/etc/hosts` to improve privacy and battery life. Use this as a template – you can add or remove lines as needed. All entries go into the hosts file.

## Why this is useful

While monitoring the network traffic of my Kindle (unregistered and jailbroken), I noticed that it constantly communicates with Amazon's servers. I measured about 2 packets per second. When the Kindle went offline, it would send over 200 packets to Amazon within a very short time.

This is not only a privacy concern, but it also drains the battery and puts unnecessary wear on the hardware.

## How it works

Place the `.sh` file in `/mnt/us/documents/` and run it either from the command line or through the Kindle interface (like any other scriptlet).

## Explanation

Ideally, we would use `REJECT` rules instead of `DROP` to prevent services from constantly trying to send packets. This consumes a lot of battery because each attempt wakes up the WLAN hardware.  
Unfortunately, `REJECT` rules do not seem to work reliably on Kindles.

However, we can still achieve the same effect by modifying the `/etc/hosts` file. This is relatively safe because it does not directly affect system stability. Just make sure to keep the first line unchanged:
```
127.0.0.1	localhost.localdomain localhost kindle
```

When a service tries to send a packet, it first checks the hosts file. Since Amazon domains are pointed to `0.0.0.0`, the WLAN service is not woken up, which saves battery power.

## Risk assessment

Only run this script if you know what you are doing and accept the risk of potentially bricking your device.  
In my opinion, however, this script should be relatively safe to execute on a rooted device. I recommend installing [KTerm](https://github.com/bfabiszewski/kterm) by bfabiszewski and/or KOReader first, so you have easy access to the command line. All changes can be reverted and should not interfere with the boot process.

## Backups

Backups of all modified files are saved in the same directory as the original:
```
/etc/hosts
/etc/iptables/iptables.rules
/etc/iptables/ip6tables.rules
```


Tested with a Kindle Paperwhite Gen 12 (Firmware 5.19.6).
