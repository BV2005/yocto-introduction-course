Homework 2: U-Boot on Raspberry Pi 4

I did this on Ubuntu (WSL2). I cloned only the v2024.10 version of U-Boot with a shallow clone and built it with the aarch64-linux-gnu- compiler using rpi_arm64_defconfig, because the Pi 4 is a 64-bit board.

I don't have a Raspberry Pi, so I couldn't test the Pi 4 build on real hardware. Instead I made a second build with qemu_arm64_defconfig and booted it in QEMU. The output is in serial.log. I also practised the SD card steps on an image file, and the list of copied files is in sdcard-files.txt.

What I learned

A shallow clone is quicker and smaller, which is fine for building one version. A full clone is useful if I need the history, for example to find which commit broke something.

The device tree file name has the chip, the model number and the letter. For the Pi 4 B it is bcm2711-rpi-4-b.dtb, and for the Pi 2 B it is bcm2836-rpi-2-b.dtb.

The Pi 4 needs start4.elf, fixup4.dat and the disable-bt overlay. It doesn't need bootcode.bin since that stage is already stored in the board's EEPROM. It has a newer GPU, so it uses the files with 4 in the name.

U-Boot can't start the board by itself. The GPU firmware runs first, reads config.txt and then loads u-boot.bin.

In config.txt, enable_uart=1 turns on the serial console, kernel=u-boot.bin tells the firmware to load U-Boot, arm_64bit=1 starts it in 64-bit mode, and dtoverlay=disable-bt frees the main UART from Bluetooth so it can be used on the pins.
