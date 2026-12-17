#!/bin/sh
PREREQ=""
prereqs() {
    echo "$PREREQ"
}

case $1 in
prereqs)
    prereqs
    exit 0
    ;;
esac

. /usr/share/initramfs-tools/hook-functions

# Copy required disk utilities to the initramfs

for b in /usr/sbin/resize2fs /usr/sbin/e2fsck /usr/bin/lsblk /usr/sbin/tune2fs /usr/bin/sha256sum /usr/bin/btrfstune ; do
	copy_exec $b
done


