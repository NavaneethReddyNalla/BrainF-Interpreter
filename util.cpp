#include "util.h"
#include <string>
#include <fstream>
#include <vector>
#include <iostream>
#include <stack>

filename_required::filename_required(char *message_) : message(message_) {}

const char *filename_required::what() const noexcept
{
    return this->message;
}

Tape::Tape() : tape(std::vector<char>(TAPE_LENGTH, 0)) {}
Tape::Tape(int length) : tape(std::vector<char>(length, 0)) {}

void Tape::increment()
{
    ++tape[pointer];
}

void Tape::decrement()
{
    --tape[pointer];
}

void Tape::moveLeft()
{
    --pointer;
}

void Tape::moveRight()
{
    ++pointer;
}

char Tape::getPointer()
{
    return tape[pointer];
}

void Tape::setPointer(char character)
{
    tape[pointer] = character;
}

void Tape::printTape(int n)
{
    std::cout << "TAPE:\n";
    for (int i{0}; i < n; ++i)
        std::cout << static_cast<int>(tape[i]) << ' ';
    std::cout << '\n';

    for (int i{0}; i < n; ++i)
    {
        if (i == pointer)
            std::cout << "* ";
        else
            std::cout << "  ";
    }

    std::cout << "\n\n";
}

void execute(std::string filename)
{
    std::ifstream input(filename, std::ios::binary);

    if (!input.is_open())
    {
        std::cerr << "File not found" << std::endl;
        return;
    }

    Tape tape;
    char currentChar;
    std::stack<std::streampos> loopStack;

    while (input)
    {
        input.get(currentChar);
        // std::cout << "For the character " << currentChar << std::endl;
        // tape.printTape(3);

        switch (currentChar)
        {
        case '+':
            tape.increment();
            break;
        case '-':
            tape.decrement();
            break;
        case '>':
            tape.moveRight();
            break;
        case '<':
            tape.moveLeft();
            break;
        case '.':
            std::cout << tape.getPointer();
            break;
        case ',':
            char tempChar;
            std::cin >> tempChar;
            tape.setPointer(tempChar);
            break;
        case '[':
            loopStack.push(input.tellg());
            break;
        case ']':
            if (loopStack.empty())
            {
                std::cerr << "Invalid Syntax! Loop Start wasn't found." << std::endl;
                exit(1);
            }

            if (tape.getPointer() != static_cast<char>(0))
            {
                input.clear();
                input.seekg(loopStack.top());
            }
            else
                loopStack.pop();

            break;
        default:
            break;
        }
    }
}
