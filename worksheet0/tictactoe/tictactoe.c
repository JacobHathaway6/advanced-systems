#include <stdio.h>
#include "tictactoe.h"


void initialize_board(char board[3][3])
{
    int row;
    int column;

    for (row = 0; row < 3; row++)
    {
        for (column = 0; column < 3; column++)
        {
            board[row][column] = ' ';
        }
    }
}


void print_board(char board[3][3])
{
    int row;
    int column;
    int position = 1;

    printf("\n");

    for (row = 0; row < 3; row++)
    {
        for (column = 0; column < 3; column++)
        {
            if (board[row][column] == ' ')
            {
                printf(" %d ", position);
            }
            else
            {
                printf(" %c ", board[row][column]);
            }
	            if (column < 2)
            {
                printf("|");
            }

            position++;
        }

        printf("\n");

        if (row < 2)
        {
            printf("---+---+---\n");
        }
    }

    printf("\n");
}


int make_move(char *cell, char player)
{
    if (cell == NULL)
    {
        return 0;
    }

    if (*cell != ' ')
    {
        return 0;
    }

    *cell = player;

    return 1;
}


int check_winner(char board[3][3], char player)
{
    int i;

    for (i = 0; i < 3; i++)
    {
        if (board[i][0] == player &&
            board[i][1] == player &&
            board[i][2] == player)
        {
            return 1;
        }
    }

    for (i = 0; i < 3; i++)
    {
        if (board[0][i] == player &&
            board[1][i] == player &&
            board[2][i] == player)
        {
            return 1;
        }
    }

    if (board[0][0] == player &&
        board[1][1] == player &&
        board[2][2] == player)
    {
        return 1;
    }

    if (board[0][2] == player &&
        board[1][1] == player &&
        board[2][0] == player)
    {
        return 1;
    }

    return 0;
}


int board_full(char board[3][3])
{
    int row;
    int column;

    for (row = 0; row < 3; row++)
    {
        for (column = 0; column < 3; column++)
        {
            if (board[row][column] == ' ')
            {
                return 0;
            }
        }
    }

    return 1;
}
