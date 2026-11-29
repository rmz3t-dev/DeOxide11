### Windows 11 Minimized
[![ko-fi](https://ko-fi.com/img/githubbutton_sm.svg)](https://ko-fi.com/E8M7215AWN)

### Tutorial
Read requirements section before continue.
- First, you must download Windows 11 iso from Microsoft sites.
- Clone this repositories into your computer.
- You can directly run this command bellow.
```
./Windows11MZBuilder <WINDOWS_11_ISO>
```
(Example)
```
./Windows11MZBuilder '../Download/Windows11.iso'
```

### Requirements
This package is required, you must install it.
- Debian-based distro
```
sudo apt install wimtools 7zip-full genisoimage
```

### Build from source
For now you can directly compile using `make` without installing any dependencies package.
