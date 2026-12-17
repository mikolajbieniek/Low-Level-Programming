#include <iostream>
#include <string>

using namespace std;

// Funkcje z zadania 2
void kopiuj(unsigned int * cel, unsigned int * zrodlo, unsigned int n);
void zeruj(unsigned int * tablica, unsigned int n);

class BigInt {
    unsigned int rozmiar;
    unsigned int * dane;

public:
    explicit BigInt(unsigned int rozmiar);

    BigInt(const BigInt & x)
        : rozmiar(x.rozmiar), dane(new unsigned[x.rozmiar]){
        kopiuj(dane, x.dane, x.rozmiar);
    }

    BigInt & operator=(const BigInt & x){
        if(rozmiar != x.rozmiar){
            unsigned * tmp = new unsigned[x.rozmiar];
            delete[] dane;
            rozmiar = x.rozmiar;
            dane = tmp;
        }
        kopiuj(dane, x.dane, x.rozmiar);
        return *this;
    }

    ~BigInt(){
        delete[] dane;
    }

    // Zadanie 3
    int dodaj(unsigned int n);
    int pomnoz(unsigned int n);
    unsigned int podzielZReszta(unsigned int n);

    BigInt & operator=(const char * liczba){
        zeruj(dane, rozmiar);
        for (size_t i = 0; liczba[i] != '\0'; i++) {
            pomnoz(10); // przesuwamy dotychczasowe cyfry w lewo
            dodaj(liczba[i] - '0'); // zamieniamy znak na cyfre i dodajemy
        }

        return *this;
    }

    friend ostream & operator << (ostream & str, const BigInt & x){
        BigInt kopia(x); // musimy miec kopie by nie modyfikowac oryginalu przez metode podzielzreszta
        string wynik;
        bool niezerowa = true;

        while(niezerowa){
            unsigned int reszta = kopia.podzielZReszta(10);
            wynik = char('0' + reszta) + wynik;

            niezerowa = false;  // zakładamy, że cała liczba jest zerem
            for (unsigned int i = 0; i < kopia.rozmiar; i++) {
                if (kopia.dane[i] != 0) {
                    niezerowa = true;
                    break;
                }
            }
        }

        return str << wynik;
    }

    // Zadanie 4
    friend BigInt operator+ (const BigInt & a, const BigInt & b);
    friend BigInt operator- (const BigInt & a, const BigInt & b);
};

BigInt::BigInt(unsigned int rozmiar)
    : rozmiar(rozmiar), dane(new unsigned[rozmiar]){
    zeruj(dane, rozmiar);
}

int main(){
    BigInt a(4);
    BigInt b(4);

    a = "12345678901234567890";
    b = "9876543210";

    cout << a + b << endl;
    cout << a - b << endl;

    return 0;
}