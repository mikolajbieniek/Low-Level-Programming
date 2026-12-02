long f(short a, int b, long c) {
    // short - 2 bytes, int - 4 bytes, long - 4 bytes (in 32 BITS linux)
    short j = a; // WORD PTR [ebp-0x14] = a
    long result = 1; // DWORD PTR[ebp-0x4] = 1
    short i = 0; // WORD PTR[ebp-0x6] = 0

    while (i < j) {
        result *= b;
        i++;
    }

    return result % 32 + c;
    }
    