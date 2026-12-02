#include <stdio.h>

void swap(void *x, void *y)
{
    int *a = (int *)x;
    int *b = (int *)y;

    int temp = *a;
    *a = *b;
    *b = temp;
}

int main(void)
{
    int first = 10;
    int second = 25;

    printf("Before swap: first = %d, second = %d\n",
           first, second);

    swap(&first, &second);

    printf("After swap: first = %d, second = %d\n",
           first, second);

    return 0;
}
