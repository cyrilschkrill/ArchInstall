#mkdir ~/DuckDuckGo
#idevicepair pair
#sleep 5
#idevicepair pair
#idevicepar validate
#ifuse --documents "com.duckduckgo.mobile.ios" ~/DuckDuckGo

sudo pacman -Syu
cp ~/DuckDuckGo/dotfiles/vimrc ~/.vimrc
echo vimrc copied [ok]
cp ~/DuckDuckGo/dotfiles/zshrc ~/.zshrc
echo zshrc copied [ok]
cp ~/DuckDuckGo/dotfiles/functions.sh ~/functions.sh
echo functions are copied [ok]
cp ~/DuckDuckGo/dotfiles/profile ~/.profile
echo profile is copied [ok]
rsync -r -progress ~/DuckDuckGo/dotfiles/config ~
echo config folder copied [ok]
mv ~/config ~/.config
source ~/.zshrc
