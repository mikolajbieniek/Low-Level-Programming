#include <iostream>

extern "C" void prostopadloscian(float a, float b, float c,
                                 float* objetosc, float* pole);

int main()
{
    float a = 2.0f;
    float b = 3.0f;
    float c = 4.0f;

    float objetosc = 0.0f;
    float pole = 0.0f;

    prostopadloscian(a, b, c, &objetosc, &pole);

    std::cout << "Objetosc: " << objetosc << "\n";
    std::cout << "Pole: " << pole << "\n";

    return 0;
}
