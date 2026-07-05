#include <stdio.h>

FILE * __cdecl __iob_func(void)
{
    static FILE * iob[3];
    iob[0] = stdin;
    iob[1] = stdout;
    iob[2] = stderr;
    return iob;
}

FILE * (* __imp___iob_func)(void) = &__iob_func;
