### Introduction
loadkeys mac-fr
ping aur.archlinux.org
# gdisk cgdisk cmds...
echo " "
echo "##############################################################"
echo "##### ALERT: gdisk and cgdisk is assume to be DONE        ####" 
echo "#####       including three partitions boot/swap/root !!! ####"
echo "##############################################################"
echo " "
lsblk
# sdX1=/dev/sdb1 BOOT PART
echo " "
echo "### Enter the name of boot part (eg /dev/sdb1): "
read sdX1
# sdX2=/dev/sdb2
echo " "
echo "### Enter the name of swap part (eg /dev/sdb2): "
read sdX2
# sdX3=/dev/sdb3
echo " "
echo "### Enter the name of root part (eg /dev/sdb3): "
read sdX3
echo "##############################################################################"
echo "System load with efi variables ? 64 = YES"
cat /sys/firmware/efi/fw_platform_size
echo "##############################################################################"
echo ""
#### File Systems
echo Setting up FAT 32 filesystem for boot part.
mkfs.fat -F 32 $sdX1
sleep 1
echo Done !
echo " "
echo Setting up SWAP filesystem for swap part. and swapon it !
mk.swap $sdX2 && swapon $sdX2 
sleep 1
echo Done !
echo " "
echo Setting up ext4 filesystem for the root part. 
mkfs.ext4 $sdX3 
sleep 1
echo Done !
echo " "
### Mounting
echo Mounting root part. into /mnt
mount $sdX3 /mnt
echo Montage succeeded !
sleep 1 
echo Mount boot part. into /mnt/boot
mount --mkdir $sdX1 /mnt/boot
echo Montage succeeded !
sleep 1
#### PACSTRAP
pacstrap -K /mnt base linux linux-firmware linux-headers intel-ucode vim dhcpcd iwd broadcom-wl-dkms base-devel git tmux libimobiledevice zsh grub efibootmgr usbmuxd ifuse rsync hyprland hyprlock hyprpaper uwsm 
#### SYSTEM
echo Generating fstab...
genfstab -U /mnt >> /mnt/etc/fstab
echo Done !
echo " "
echo "Preparing entering in archchroot session..."
echo "idevicepair tentative connection 1..."
idevicepair pair
echo "sleep for you to trust the device on your iphone..."
sleep 7
idevicepair pair
idevicepair validate
pacman -Sy ifuse
ifuse --list-apps
mkdir /DuckDuckGo
ifuse --documents "com.duckduckgo.mobile.ios" /DuckDuckGo
rsync -r --progress /DuckDuckGo/"06 Scripts"/archchroot-script.sh /mnt
echo archchroot script hs been well copied !!!
sleep 4

echo Entering in chroot session...
arch-chroot /mnt

