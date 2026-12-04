
NASM = nasm
CC = gcc

SRC = worksheet1/src

all: $(SRC)/task1 $(SRC)/task1_2 $(SRC)/task2_1 $(SRC)/task2_2 $(SRC)/task2_3

$(SRC)/driver.o: $(SRC)/driver.c
	$(CC) -m32 -c $< -o $@

$(SRC)/asm_io.o: $(SRC)/asm_io.asm $(SRC)/asm_io.inc
	$(NASM) -I $(SRC)/ -f elf $(SRC)/asm_io.asm -o $@

$(SRC)/task1.o: $(SRC)/task1.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

$(SRC)/task1_2.o: $(SRC)/task1_2.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

$(SRC)/task2_1.o: $(SRC)/task2_1.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

$(SRC)/task2_2.o: $(SRC)/task2_2.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

$(SRC)/task2_3.o: $(SRC)/task2_3.asm
	$(NASM) -I $(SRC)/ -f elf $< -o $@

$(SRC)/task1: $(SRC)/driver.o $(SRC)/task1.o $(SRC)/asm_io.o
	$(CC) -m32 $^ -o $@

$(SRC)/task1_2: $(SRC)/driver.o $(SRC)/task1_2.o $(SRC)/asm_io.o
	$(CC) -m32 $^ -o $@

$(SRC)/task2_1: $(SRC)/driver.o $(SRC)/task2_1.o $(SRC)/asm_io.o
	$(CC) -m32 $^ -o $@

$(SRC)/task2_2: $(SRC)/driver.o $(SRC)/task2_2.o $(SRC)/asm_io.o
	$(CC) -m32 $^ -o $@

$(SRC)/task2_3: $(SRC)/driver.o $(SRC)/task2_3.o $(SRC)/asm_io.o
	$(CC) -m32 $^ -o $@

clean:
	rm -f $(SRC)/*.o $(SRC)/task1 $(SRC)/task1_2 $(SRC)/task2_1 $(SRC)/task2_2 $(SRC)/task2_3

.PHONY: all clean
