#include <iostream>

extern "C" void hello_c();

int main() {
    std::cout << "Calling Fortran..." << std::endl;
    hello_c();
    return 0;
}
