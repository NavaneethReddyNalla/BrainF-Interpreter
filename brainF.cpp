#include <iostream>
#include <string>
using namespace std;

#include "util.h"

int main(int argc, char **argv)
{
    // cout << argv[0] << endl;
    if (argc <= 1)
    {
        char *message = "Filename is required!";
        throw filename_required(message);
    }

    char *fn{argv[1]};
    int length{0};
    for (int i{0}; fn[i] != '\0'; ++i)
        ++length;

    string filename(fn, fn + length);
    execute(filename);

    return 0;
}
