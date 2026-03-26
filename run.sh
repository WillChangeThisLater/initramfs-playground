#!/bin/bash

HELPFILE=$(mktemp)
cat <<'EOF' > "$HELPFILE"
Warning:

You will NOT be able to run these executables directly - they
look for shared object files in hardcoded locations
you'll need to use chroot to pretend initramfs is root

```bash
$ /initramfs/bin/busybox
qemu-aarch64: Could not open '/lib/ld-musl-aarch64.so.1': No such file or directory
$ chroot initramfs /bin/busybox
BusyBox v1.37.0 (2025-12-16 14:19:28 UTC) multi-call binary.
BusyBox is copyrighted by ...
```
EOF


# this allows me to run arm64 images (i am on x86)
docker run --privileged --rm tonistiigi/binfmt --install arm64 >/dev/null
docker run --rm --platform linux/arm64 -v "$HELPFILE":/help.txt -v "$(pwd)/initramfs":/initramfs -it arm64v8/debian:bookworm-slim  /bin/bash -c "cat /help.txt && /bin/bash"
