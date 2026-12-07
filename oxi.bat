@echo off
set ISO_IS=D:

if exist "E:\sources\install.wim" (
    set ISO_IS=E:
)
if exist "F:\sources\install.wim" (
    set ISO_IS=F:
)
if "%1" == "" (
    call :Help
)
if "%1" == "help" (
    call :Help
)
if "%1" == "edition" (
    call :Print "Available Windows Edition"
    call :Print "       home         Windows 11 HOME"
    call :Print "       pro          Windows 11 PRO"
)
if "%1" == "disk" (
    call :SingleLineDiskpart "list disk"
)
if "%1" == "install" (
    if "%2" == "" (
        call :Print "Disk cannot be empty!"
        call :Help
        goto :eof
    )
    if "%3" == "" (
        call :Print "Select windows edition! run 'oxi edition' to show available windows edition."
        call :Help
        goto :eof
    )
    call :Print "Partitioning disk %2..."
    call :ResetCommand
    call :WriteCommand "select disk %2"
    call :WriteCommand "clean"
    call :WriteCommand "convert gpt"
    call :WriteCommand "create partition efi size=100"
    call :WriteCommand "format quick fs=fat32 label='EFI'"
    call :WriteCommand "assign letter=J"
    call :WriteCommand "create partition primary"
    call :WriteCommand "format quick fs=ntfs label='DeOxide11'"
    call :WriteCommand "assign letter=R"
    call :WriteCommand "exit"
    call :DiskpartScriptRun
    if "%3" == "home" (
        call :Print "Installing windows home edition..."
        dism /Apply-Image /ImageFile:%ISO_IS%\sources\install.wim /Index:1 /ApplyDir:R:\
    )
    if "%3" == "pro" (
        call :Print "Installing windows pro edition..."
        dism /Apply-Image /ImageFile:%ISO_IS%\sources\install.wim /Index:6 /ApplyDir:R:\
    )
    call :Print "Installing windows bootloader..."
    bcdboot R:\Windows /s J: /f UEFI
    call :Print "Installing unattend..."
    call :AddToWindows "%ISO_IS%\autounattend.xml" "R:\Windows\Panther" "unattend.xml"
    call :Print "Installation complete! now you can reboot this pc."
)
goto :eof

:Help
    call :Print "DeOxide Utility Setup (0.1.0)"
    call :Print "       oxi ..."
    call :Print "       oxi disk                                show all available disk"
    call :Print "       oxi edition                             show all available windows edition"
    call :Print "       oxi install [DISK] [EDITION]            install windows into selected disk"
    goto :eof

:Print
    echo %~1
    goto :eof

:AddToWindows
    if not exist "%~2" (
        mkdir %~2
    )
    if exist "%~2\%~3" (
        del %~2\%~3
    )
    copy %~1 %~2\%~3
    goto :eof

:DeleteFromWindows
    if "%~1" == "" (
	   goto :eof
    )
    del R:\%~1
    goto :eof

:WriteCommand
    echo %~1 >> .diskpart.txt
    goto :eof

:ResetCommand
    if exist ".diskpart.txt" (
        del .diskpart.txt
    )
    goto :eof

:SingleLineDiskpart
    echo %~1 > .diskpart.txt
    diskpart /s .diskpart.txt
    del .diskpart.txt
    goto :eof

:DiskpartScriptRun
    diskpart /s .diskpart.txt
    del .diskpart.txt
    goto :eof
