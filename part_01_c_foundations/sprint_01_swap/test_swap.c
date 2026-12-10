#include "swap.h"

#include <stdio.h>

int main(void)
{
    int a = 1;
    int b = 2;

    /* Given two integers, when swapped, then their values are exchanged. */
    if (!swap_ints(&a, &b) || a != 2 || b != 1) {
        fputs("swap failed\n", stderr);
        return 1;
    }

    /* Given an invalid pointer, when swapped, then neither value changes. */
    if (swap_ints(NULL, &b) || swap_ints(&a, NULL) || a != 2 || b != 1) {
        fputs("null pointer handling failed\n", stderr);
        return 1;
    }

    /* Given the same address twice, when swapped, then its value is unchanged. */
    if (!swap_ints(&a, &a) || a != 2) {
        fputs("alias handling failed\n", stderr);
        return 1;
    }

    return 0;
}
