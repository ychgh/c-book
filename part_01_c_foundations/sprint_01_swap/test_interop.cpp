#include "swap.h"

int main()
{
    int first = 3;
    int second = 4;

    // Given C++ callers, when calling the C API, then C linkage works.
    return swap_ints(&first, &second) && first == 4 && second == 3 ? 0 : 1;
}
