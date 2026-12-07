delete() {
    # Windows HOME
    wimupdate win11iso/sources/install.wim 1 --command="delete --force --recursive '$1'"
    # Windows PRO
    wimupdate win11iso/sources/install.wim 6 --command="delete --recursive '$1'"
}

modification() {
    # Modify ISO here
    delete "/Program Files (x86)/Microsoft"
    delete "/Program Files/WindowsApps/Microsoft.MicrosoftOfficeHub_19.2506.56051.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.MicrosoftSolitaireCollection_4.25.4290.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.GamingApp_2605.900.13.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.WindowsStore_22506.1400.2.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.Paint_11.2601.440.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.ZuneMusic_11.2512.10.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.XboxGamingOverlay_7.325.7221.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.StorePurchaseApp_22509.1400.2.0_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.XboxIdentityProvider_12.130.2510.6003_x64__8wekyb3d8bbwe"
    delete "/Program Files/WindowsApps/Microsoft.Xbox.TCUI_1.23.28005.0_x64__8wekyb3d8bbwe"
    delete "/Windows/WinSxS/amd64_microsoft-windows-onedrive-setup_31bf3856ad364e35_10.0.26100.8521_none_c0f94796d61d5d64"
    delete "/Windows/assembly/NativeImages_v4.0.30319_32"
    delete "/Windows/assembly/NativeImages_v4.0.30319_64"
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
modification
genisoimage -iso-level 4 -allow-limited-size -b efi/microsoft/boot/efisys.bin -o "DeOxide11_Client_x64_26H2.iso" win11iso
rm -r "win11iso"