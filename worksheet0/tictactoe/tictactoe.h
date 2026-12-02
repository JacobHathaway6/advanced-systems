#ifndef TICTACTOE_H
#define TICTACTOE_H

void initialize_board(char board[3][3]);
void print_board(char board[3][3]);
int make_move(char *cell, char player);
int check_winner(char board[3][3], char player);
int board_full(char board[3][3]);

#endif
