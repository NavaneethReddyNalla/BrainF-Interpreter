#include <vector>
#include <string>
#include <exception>

#define TAPE_LENGTH 30000

void execute(std::string filename);

class filename_required : public std::exception
{
private:
    char *message;

public:
    filename_required(char *message_);
    const char *what() const noexcept;
};

class Tape
{
    std::vector<char> tape;
    int pointer{0};

public:
    Tape();
    Tape(int length);
    void increment();
    void decrement();
    void moveLeft();
    void moveRight();
    void setPointer(char);
    char getPointer();
    void printTape(int);
};
