echo "########################################"
echo "#### Welcome to post install Script ####"
echo "########################################"
mkdir /DuckDuckGo
idevicepair pair
sleep 5
idevicepair pair
idevicepair validate
ifuse --documents "com.duckduckgo.mobile.ios" /DuckDuckGo
echo " "
echo Installing root zshrc
cp /DuckDuckGo/dotfiles/zshrc /root/.zshrc
source /root/.zshrc
echo ".zshrc root OK"
echo " "
echo Changing shell to zsh...
chsh -s /bin/zsh root
echo "Well done !"

echo "Setting up internet connection... prise SHIFT"
ip link set enp0s20u2c4i2 up
systemctl enable dhcpcd@enp0s20u2c4i2 
systemctl start dhcpcd@enp0s20u2c4i2 
ping aur.archlinux.org

echo Installing vim config and plugin
cp /DuckDuckGo/dotfiles/vimrc /root/.vimrc
sh /DuckDuckGo/dotfiles/vimplug_installScript.sh
vim
