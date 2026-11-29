#include <stdlib.h>
#include <string>

void adds(std::string fromPath, std::string destPath) {
	system(std::string("cp -f assets" + fromPath + " windows11_extracted" + destPath).c_str());
}

void removes(std::string path) {
	system(std::string("rm -r windows11_extracted" + path).c_str());
}

void removes_install(std::string path) {
	system(std::string("wimupdate windows11_extracted/sources/install.wim 1 --command 'delete --recursive " + path + "'").c_str());
}
