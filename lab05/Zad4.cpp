#include <iostream>
#include <iomanip>

extern "C" void tablicuj(double a, double b, double P, double Q,
                         double xmin, double xmax, int k, double *wartosci);

int main()
{
    double a = 2;
    double b = 3;
    double P = 1;
    double Q = 1;
    double xmin = 0;
    double xmax = 0.5;

    const int k = 3;
    double wartosci[k];

    tablicuj(a, b, P, Q, xmin, xmax, k, wartosci);

    for (int i = 0; i < k; i++)
    {
        std::cout << std::fixed << std::setprecision(2)
                  << wartosci[i] << "\n";
    }

    return 0;
}

/* Wyjście:
0.00
5.00
0.00
*/
