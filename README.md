This is a thin docker container wrapper over `initramfs`. `initramfs` contains postmarket's initalization code. My understanding is that this is the first thing postmarketos handles in "user space" after it starts up its own internals. You might change initramfs if you want to:

  * Change your system manager from open-rc to systemd
  * Run hardware-specific setup like initializing peripherals, loading firmware, enabling splash screens, etc.
  * Add debugging breadcrumbs ;)
