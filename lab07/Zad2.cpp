#include <iostream>

extern "C" double wartosc(double a, double b, double x, int n);

int main() {
    double wynik = wartosc(4.0, 3.0, 2.0, 2);
    std::cout << wynik << '\n'; // 121
}
