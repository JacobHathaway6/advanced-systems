#include <stdio.h>

void print_array(int *arr, int width, int height)
{
    for (int row = 0; row < height; row++)
    {
        for (int column = 0; column < width; column++)
        {
            printf("%d ", *(arr + row * width + column));
        }

        printf("\n");
    }
}

int main(void)
{
    int numbers[3][4] = {
        {1, 2, 3, 4},
        {5, 6, 7, 8},
        {9, 10, 11, 12}
    };

    print_array(&numbers[0][0], 4, 3);

    return 0;
}
