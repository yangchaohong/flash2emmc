TARGET=/dev/mmcblk2

dd if=syter_boot_sdnand_bin_card.bin of=$TARGET bs=1K seek=8
dd if=syter_boot_sdnand_bin_card.bin of=$TARGET bs=1K seek=128

sync
