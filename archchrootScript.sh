echo "####################################"
echo "## Welcome to arch-chroot session ##"
echo "####################################"
echo ""
echo "Configuration /etc/localtime ---> /Europe/Paris"
ln -sf /usr/share/zoneinfo/Europe/Paris /etc/localtime
hwclock --systohc
echo Setting up KEYMAP as mac-fr in /etc/vconsole.conf
touch /etc/vconsole.conf && echo "KEYMAP=mac-fr" >> /etc/vconsole.conf
echo Setting up LANG as en_US.UTF-8 in /etc/local.conf
touch /etc/locale.conf && echo "LANG=en_US.UTF-8" >> /etc/locale.conf
touch /etc/hostname && echo "schkrillZ" >> /etc/hostname
echo schkrillZ is the official hostname
echo " "
echo Executing local-gen...
locale-gen
echo " "
echo "##############################"
echo "## Generating root password ##"
echo "##############################"
passwd
echo " "
echo "######################"
echo "## Creating account ##"
echo "######################"
echo "Enter account's name:"
read account_name
useradd -m -g users -G wheel,storage,power -s /bin/zsh $account_name
echo $account_name account was been well created with home !
echo " "
echo "##############################"
echo "Modifying /etc/sudoers file..."
echo "Defaults rootpw" >> /etc/sudoers
echo "%wheel ALL=(ALL:ALL) ALL" >> /etc/sudoers
echo Done !
echo "##############################"
echo " "
echo "###################"
echo "## Initiate CPIO ##"
echo "###################"
mkinitcpio -P

### GRUB
echo " "
echo "#########################"
echo "#### Installing GRUB ####"
echo "#########################"
grub-install --removable --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB
grub-mkconfig -o /boot/grub/grub.cfg 

echo "Exit. Umount -R /mnt and then, reboot !"
exit


