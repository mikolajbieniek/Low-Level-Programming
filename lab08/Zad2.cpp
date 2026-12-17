#include <cstdio>

void kopiuj(unsigned int *cel, unsigned int *zrodlo, unsigned int n);
void zeruj(unsigned int *tablica, unsigned int n);

int main() {
    unsigned int zrodlo[] = {1, 2, 3, 4, 5};
    unsigned int cel[5];

    kopiuj(cel, zrodlo, 5);

    for (int i = 0; i < 5; i++)
        printf("%u ", cel[i]);

    printf("\n");

    zeruj(cel, 5);

    for (int i = 0; i < 5; i++)
        printf("%u ", cel[i]);

    printf("\n");

    return 0;
}
