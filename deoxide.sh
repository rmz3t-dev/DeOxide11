delete() {
    # Windows HOME
    rm -r "win11iso/sources/install_1$1"
    # Windows PRO
    rm -r "win11iso/sources/install_2$1"
}

modification() {
    # Modify ISO here
    delete "/Program Files (x86)/Microsoft"
    delete "/Program Files (x86)/Internet Explorer"
    delete "/Program Files (x86)/Windows Mail"
    delete "/Program Files (x86)/Windows Media Player"
    delete "/Program Files (x86)/Windows NT"
    delete "/Program Files (x86)/Windows Photo Viewer"
    delete "/Program Files/Internet Explorer"
    delete "/Program Files/Windows Mail"
    delete "/Program Files/Windows Media Player"
    delete "/Program Files/Windows NT"
    delete "/Program Files/Windows Photo Viewer"
    delete "/Program Files/WindowsApps/Microsoft.MicrosoftOfficeHub*"
    delete "/Program Files/WindowsApps/Microsoft.GamingApp*"
    delete "/Program Files/WindowsApps/Microsoft.WindowsStore*"
    delete "/Program Files/WindowsApps/Microsoft.WindowsFeedbackHub*"
    delete "/Program Files/WindowsApps/Microsoft.MicrosoftSolitaireCollection*"
    delete "/Program Files/WindowsApps/Microsoft.StorePurchaseApp*"
    delete "/Program Files/WindowsApps/Microsoft.Paint*"
    delete "/Program Files/WindowsApps/Microsoft.ZuneMusic*"
    delete "/Program Files/WindowsApps/Microsoft.Windows.Photos*"
    delete "/Program Files/WindowsApps/Microsoft.Xbox*"
    delete "/Program Files/WindowsApps/Microsoft.SecHealthUI*"
    delete "/Program Files/WindowsApps/Microsoft.GetHelp*"
    delete "/Program Files/WindowsApps/Microsoft.Outlook*"
    delete "/Program Files/WindowsApps/Microsoft.YourPhone*"
    delete "/Program Files/WindowsApps/Microsoft.Bing*"
    delete "/Program Files/WindowsApps/Clipchamp*"
    delete "/Windows/WinSxS/Backup"
    delete "/Windows/WinSxS/amd64_microsoft-windows-onedrive-setup*"
    delete "/Windows/WinSxS/amd64_microsoft-windows-senseclient*"
    delete "/Windows/WinSxS/amd64_dual_helloface*"
    delete "/Windows/assembly/NativeImages*"
    delete "/Windows/assembly/NativeImages*"
}

if [ "$(whoami)" != "root" ]; then
    echo "Please run with root permission (sudo)!"
    exit 1
fi

if [ "$1" != "--skip-extract" ]; then
    if [ -d "win11iso" ]; then
        rm -r "win11iso"
    fi
    7z x "$1" -owin11iso
fi

if [ -e "DeOxide11_Client_x64_26H2.iso" ]; then
    rm DeOxide11_Client_x64_26H2.iso
fi

cp oxi.bat win11iso/
cp autounattend.xml win11iso/
wimupdate win11iso/sources/boot.wim 2 --command="delete --recursive /setup.exe"
wimupdate win11iso/sources/boot.wim 2 --command="rename /Windows/System32/cmd.exe /setup.exe"
mkdir win11iso/sources/boot
wimmountrw win11iso/sources/boot.wim 2 win11iso/sources/boot
printf "cd Console\ned QuickEdit\n0\nq\ny\n" | chntpw -e win11iso/sources/boot/Windows/System32/config/DEFAULT
wimunmount --commit win11iso/sources/boot
rm -rf "win11iso/sources/boot"
mkdir win11iso/sources/install_1 win11iso/sources/install_2
winmountrw win11iso/sources/install.wim 1 win11iso/sources/install_1
winmountrw win11iso/sources/install.wim 6 win11iso/sources/install_2
modification
winunmount --commit win11iso/sources/install_1
winunmount --commit win11iso/sources/install_2
rm -r "win11iso/sources/install_1" "win11iso/sources/install_2"
genisoimage -iso-level 4 -allow-limited-size -b efi/microsoft/boot/efisys.bin -o "DeOxide11_Client_x64_26H2.iso" win11iso
rm -r "win11iso"