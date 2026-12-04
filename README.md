README

I apologise for the lack of screenshots, I have tried to paste in my results as much as possible.

## Worksheet 1 – Task 1

### Task 1

1:

My first program shows I can write and execute a basic x86 assembly function. My program defines two integer values in a global memory and it adds them together. The function "asm_main" loads the first integer into my EAX register and uses the "mov" function. It then uses the "add" function to add the second integer to the EAX register. The result is printed using "print_int" which is a function from "asm_io.asm". The C driver program is used to call the assembly function as this allows the assembly program to be executed through the standard "main" function. The two integers used in my program are 10 and 20. The program
therefore outputs 30.

2:

My program shows how to actually receive integer input from the user in assembly language. The read_int function read a number and returns in in the EAX register. The program stores each number in memory using the mov instruction. The two values are loaded into EAX and added using the add instruction. The result is stored in a variable called result. My program then uses print_string to display text and print_int to display the numbers and final answer. The program was tested by entering 343 and 57, and it correctly displayed the sum of 400.

![Task 1](screenshots/task1.png)

## Task 2

1:

My program shows how to use loops and conditional jumps in x86 assembly. It reads the user's name one character at a time using the read_char function. Each character is stored in a memory buffer. A zero byte is added at the end to mark the end of the string. My program then asks the user how many times to print the welcome message. It uses the cmp instruction with conditional jumps to check that the number is greater than 50 and less than 100. Given that the number is valid, the loop prints a welcome message and the user's name on the end. The repetition counter becomes smaller each time using the dec instruction. The loop continues until the counter reaches zero. If the number is invalid, the program prints an error message.

![Task 2.1](screenshots/task2_1.png)
![Task 2.1 Invalid](screenshots/task2_1_invalid.png)

2:

My program defines an array containing the integers from 1 to 100. It calculates the total using a loop to visit each part of the array. The ESI register is used as a pointer to the current array element. The EAX register stores the running total while ECX is used as the loop counter. Each time the loop runs, the current element is added to EAX and ESI is increased by 4 bytes to point to the next integer. The loop instruction decreases ECX and repeats the loop until the counter reaches zero. Once all 100 elements have been processed, the program prints the total. The program was tested and produced the expected result of 5050.

![Task 2.2](screenshots/task2_2.png)

3:

My program extends the previous array summing program by letting the user to select a range of array positions. The user can enter a starting and ending position and the program checks that both values are between 1 and 100 and that the starting position is not greater than the ending position. The ESI register is used as a pointer to the first selected array element. The program calculates the right memory address by taking away one from the starting position and multiplying it by four as each integer occupies four bytes. The number of elements to sum is calculated by taking the starting position away from the ending position and adding one. A loop adds each selected array element to the running total and this moves the pointer forward by four bytes each time. My program was tested with valid and invalid ranges (As seen below).

	My output:

jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 1
Enter the ending position (1-100): 100
The sum of that range is: 5050
jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 10
Enter the ending position (1-100): 15
The sum of that range is: 75
jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 5
Enter the ending position (1-100): 5
The sum of that range is: 5
jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 0
Enter the ending position (1-100): 10
Error: invalid range. Use positions 1 to 100, with start <= end.
jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 10
Enter the ending position (1-100): 101
Error: invalid range. Use positions 1 to 100, with start <= end.
jacob2.hathaway@live.uwe.ac.uk@csctcloud:~/advanced-systems/worksheet1/src$ ./task2_3
Enter the starting position (1-100): 20
Enter the ending position (1-100): 10
Error: invalid range. Use positions 1 to 100, with start <= end.


![Task 2.3](screenshots/task2_3.png)


## Task 3

I created a Makefile to compile and link the assembly programs for Tasks 1 and 2 more automatically. The Makefile contains an `all` target, which builds all five
programs when I run `make` from the repository root. I added a `clean` target to remove the generated object files and executables. This allows the programs to be rebuilt from the original source files. The Makefile uses variables for the compiler, assembler and source directory. This makes the build commands easier to maintain.


![Task 3](screenshots/task3.png)

