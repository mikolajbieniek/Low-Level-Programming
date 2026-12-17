#include <iostream>

extern "C" int iloczyn(int n, ...);

int main() {
    int wynik1 = iloczyn(4, 1, 2, 3, 4);
    int wynik2 = iloczyn(10, 1, 2, 3, 4, 1, 1, 1, 1, 1, 10);

    std::cout << "Wynik 1: " << wynik1 << '\n';  // 24
    std::cout << "Wynik 2: " << wynik2 << '\n';  // 240

    return 0;
}
