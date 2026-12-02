#include <stdlib.h>
#include <unistd.h>
#include <sys/stat.h>
#include <string>
#define BOOT_WIM 1
#define INSTALL_WIM 2

class RMZ {
public:
    static void Print(std::string MESSAGE);
    static void Abort(std::string MESSAGE);
    static void Mkdir(std::string DIR);
    static bool IsExists(std::string PATH);
    static void Command(std::string COMMAND);
    static void AddToISO(std::string FROM_PATH, std::string DEST_PATH);
    static void Delete(std::string PATH);
    static void DeleteFromISO(std::string PATH);
    static void DeleteFromWIM(int WIM_TYPE, std::string PATH);
};