#include <stdio.h>

int compare_arrays(const int *ptr1, const int *ptr2, int length)
{
    if (ptr1 == NULL || ptr2 == NULL)
    {
        return 0;
    }

    for (int i = 0; i < length; i++)
    {
        if (ptr1[i] != ptr2[i])
        {
            return 0;
        }
    }

    return 1;
}

int main(void)
{
    int array1[] = {10, 20, 30};
    int array2[] = {10, 20, 30};
    int array3[] = {10, 20, 40};

    printf("array1 and array2: %d\n",
           compare_arrays(array1, array2, 3));

    printf("array1 and array3: %d\n",
           compare_arrays(array1, array3, 3));

    printf("null pointer: %d\n",
           compare_arrays(NULL, array2, 3));

    return 0;
}
