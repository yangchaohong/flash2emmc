#losetup -P /dev/loop5 ./aaa.raw
#TARGET=/dev/loop5
TARGET=/dev/mmcblk2

dd if=syter_boot_sdnand_bin_card.bin of=$TARGET bs=1K seek=8
dd if=syter_boot_sdnand_bin_card.bin of=$TARGET bs=1K seek=128

sfdisk $TARGET << EOF
label: dos

2048,12M,c,*
,+,83
EOF

mkfs.fat -F 16 ${TARGET}p1
mount ${TARGET}p1 ./mnt
cp zImage ./mnt
cp sunxi.dtb ./mnt
cp config.txt ./mnt
umount ./mnt

mkfs.ext4 ${TARGET}p2
mount ${TARGET}p2 ./mnt
cp -ax / ./mnt
#cp -ax /home/ych/abcalc/rootfs ./mnt
sync
umount ./mnt

#losetup -d /dev/loop5
