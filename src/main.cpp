#include <string>
#include <stdlib.h>
#include <stdio.h>
#include <sys/stat.h>
#include <unistd.h>
#include "needed.h"

int main(int argc, char *argv[]) {
	if (argc < 2) {
		printf("[ERROR] windows iso cannot be empty!\n");
		return 1;
	}
	
	printf("- extracting windows iso...\n");
	removes("/*");
	removes("/../Windows11MZ.iso");
	mkdir("windows11_extracted", 0755);
	if (access("windows11_extracted", F_OK) == 0)
		system(std::string("7z x '" + std::string(argv[1]) + "' -owindows11_extracted").c_str());

	printf("- modification start, please wait!\n");
	removes("/*.xml");
	adds("/autounattend.xml", "/");
	removes_install("/Windows/WUModels");
	system("wimoptimize windows11_extracted/sources/install.wim");

	printf("- building modified iso...\n");
	system("genisoimage -b boot/etfsboot.com -iso-level 2 -joliet -e efi/microsoft/boot/efisys.bin -o Windows11MZ.iso windows11_extracted");
	removes("/../windows11_extracted");
	printf("- build done! now you can burn this iso into your flashdisk and install windows.\n");
	return 0;
}
