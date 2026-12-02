#include "needed.h"

void RMZ::Print(std::string MESSAGE) {
	printf("%s\n", MESSAGE.c_str());
}

void RMZ::Abort(std::string MESSAGE) {
	Print(MESSAGE);
	exit(0);
}

void RMZ::Mkdir(std::string DIR) {
	mkdir(DIR.c_str(), 0755);
}

bool RMZ::IsExists(std::string PATH) {
	if (access(PATH.c_str(), F_OK) == 0)
		return true;
	return false;
}

void RMZ::Command(std::string COMMAND) {
	system(COMMAND.c_str());
}

void RMZ::AddToISO(std::string FROM_PATH, std::string DEST_PATH) {
	system(std::string("cp -f assets" + FROM_PATH + " windows11_extracted" + DEST_PATH).c_str());
}

void RMZ::Delete(std::string PATH) {
	system(std::string("rm -r " + PATH).c_str());
}

void RMZ::DeleteFromISO(std::string PATH) {
	system(std::string("rm -r windows11_extracted" + PATH).c_str());
}

void RMZ::DeleteFromWIM(int WIM_TYPE, std::string PATH) {
	std::string wim_src;
	if (WIM_TYPE == 1)
		wim_src = "boot.wim";
	if (WIM_TYPE == 2)
		wim_src = "install.wim";
	system(std::string("wimupdate windows11_extracted/sources/" + wim_src + " 1 --command 'delete --recursive " + PATH + "'").c_str());
}