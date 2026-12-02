#include "needed.h"

int main(int argc, char *argv[]) {
	if (argc < 2)
		RMZ::Abort("[ERROR] windows iso cannot be empty!");

	RMZ::Print("- cleaning work directory...");
	RMZ::Delete("windows11_extracted");
	RMZ::Delete("Windows11MZ.iso");
	
	RMZ::Print("- extracting windows iso...");
	RMZ::Mkdir("windows11_extracted");
	if (RMZ::IsExists("windows11_extracted"))
		RMZ::Command("7z x '" + std::string(argv[1]) + "' -owindows11_extracted");

	RMZ::Print("- modding iso..., please wait!");
	RMZ::DeleteFromISO("/*.xml");
	RMZ::AddToISO("/autounattend.xml", "/");

	RMZ::Print("- modding install wim...");
	RMZ::DeleteFromWIM(INSTALL_WIM, "/Windows/WUModels");

	RMZ::Print("- optimizing final wim...");
	RMZ::Command("wimoptimize windows11_extracted/sources/install.wim");

	RMZ::Print("- building modified iso...");
	RMZ::Command("genisoimage -b boot/etfsboot.com -iso-level 2 -joliet -e efi/microsoft/boot/efisys.bin -o Windows11MZ.iso windows11_extracted");
	RMZ::Delete("windows11_extracted");
	RMZ::Abort("- build done! now you can burn this iso into your flashdisk and install windows.");
}