#include <stdio.h>

int main(void)
{
    FILE *file = fopen("foo.txt", "r");

    if (file == NULL)
    {
        printf("Could not open foo.txt\n");
        return 1;
    }

    int number;
    int sum = 0;

    while (fscanf(file, "%d", &number) == 1)
    {
        sum += number;
    }

    fclose(file);

    printf("Sum: %d\n", sum);

    return 0;
}
