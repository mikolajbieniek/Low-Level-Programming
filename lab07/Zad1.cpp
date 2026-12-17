#include <iostream>

extern "C" int suma(int n, int* tab);

int main() {
    int tab[] = {1, 2, 3, 4};
    int wynik = suma(4, tab); // 10
    std::cout << wynik << '\n';
}
