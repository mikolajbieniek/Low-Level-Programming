#include <stdio.h>

extern int iloczyn(int n, int * tab);

int main() {
    int tab[] = {2,3,4,5};
    int n = sizeof(tab) / sizeof(tab[0]);
    int wynik = iloczyn(n, tab);
    printf("Iloczyn: %d\n", wynik);
    return 0;
}
