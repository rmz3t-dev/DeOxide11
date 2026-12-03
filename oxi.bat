@echo off

if "%1" == "" (
    call :Help
)
if "%1" == "help" (
    call :Help
)
if "%1" == "edition" (
    if "%2" == "" (
	    call :Print "Target image cannot be empty!"
	    call :Help
	    goto :eof
    )
    dism /Get-ImageInfo /ImageFile:%2\sources\install.wim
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
        call :Print "Target image cannot be empty!"
        call :Help
        goto :eof
    )
    if "%4" == "" (
        call :Print "Select windows edition! run 'oxi edition ...' to show available windows edition."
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
    call :WriteCommand "format quick fs=ntfs label='Windows'"
    call :WriteCommand "assign letter=R"
    call :WriteCommand "exit"
    call :DiskpartScriptRun
    call :Print "Installing windows edition %4..."
    dism /Apply-Image /ImageFile:%3\sources\install.wim /Index:%4 /ApplyDir:R:\
    call :Print "Installing windows bootloader..."
    bcdboot R:\Windows /s J: /f UEFI
    call :Print "Debloating windows apps..."
    call :Print "Installation complete! now you can reboot this pc."
)
goto :eof

:Help
    echo DeOxide Utility Setup (0.1.0)
    echo 		oxi ...
    echo 		oxi disk 				show all available disk
    echo 		oxi edition [IMAGE] 			show all available windows edition
    echo 		oxi install [DISK] [IMAGE] [INDEX]	install windows into selected disk
    goto :eof

:Print
    echo %~1
    goto :eof

:AddToWindows
    goto :eof

:DeleteFromWindows
    if "%~1" == "" (
	goto :eof
    )
    del R:\%~1
    goto :eof

:WriteRegistry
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
