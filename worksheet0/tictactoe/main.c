#include <stdio.h>
#include "tictactoe.h"

int main(void)
{
    char board[3][3];
    char current_player = 'X';
    int choice;
    int row;
    int column;
    int game_over = 0;

    initialize_board(board);

    printf("Welcome to Tic-Tac-Toe!\n");
    printf("Player X and Player O take turns.\n");

    while (game_over == 0)
    {
        print_board(board);

        printf("Player %c, choose a position (1-9): ", current_player);

        if (scanf("%d", &choice) != 1)
        {
            printf("Invalid input. Please enter a number.\n");

            while (getchar() != '\n')
            {
            }

            continue;
        }

        if (choice < 1 || choice > 9)
        {
            printf("Please choose a position between 1 and 9.\n");
            continue;
        }

        row = (choice - 1) / 3;
        column = (choice - 1) % 3;

        if (make_move(&board[row][column], current_player) == 0)
        {
            printf("That position is already taken. Try again.\n");
            continue;
        }

        if (check_winner(board, current_player) == 1)
        {
            print_board(board);
            printf("Player %c wins!\n", current_player);
            game_over = 1;
        }
        else if (board_full(board) == 1)
        {
            print_board(board);
            printf("It's a draw!\n");
            game_over = 1;
        }
        else
        {
            if (current_player == 'X')
            {
                current_player = 'O';
            }
            else
            {
                current_player = 'X';
            }
        }
    }

    return 0;
}
