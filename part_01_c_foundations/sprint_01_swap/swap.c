#include "swap.h"

int swap_ints(int *first, int *second)
{
    if (!first || !second) {
        return 0;
    }

    int temp = *first;
    *first = *second;
    *second = temp;
    return 1;
}
