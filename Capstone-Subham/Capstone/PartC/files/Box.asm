// Box.asm for K = 26
// Box starts at row 26 (address 16384 + 32*26 = 17216)
// Width: 3 words = 48 pixels  ((26 mod 4) + 1 = 3)
// Height: 20 rows (rows 26..45)

(MAIN)
@KBD
D=M
@SET_BLACK
D;JNE      // If any key is pressed, jump to SET_BLACK

// If no key, fill = 0 (white)
@0
D=A
@fill
M=D
@DRAW
0;JMP

(SET_BLACK)
// If key pressed, fill = -1 (black)
@1
D=-A
@fill
M=D

(DRAW)
// Set starting address
@17216
D=A
@ptr
M=D

// Set row counter to 20
@20
D=A
@row_count
M=D

(DRAW_ROW)
// Words per row = 3
@3
D=A
@col_count
M=D

(DRAW_COL)
// Draw one word (16 pixels)
@fill
D=M
@ptr
A=M
M=D
@ptr
M=M+1      // next word in the row

@col_count
M=M-1
D=M
@DRAW_COL
D;JGT      // more words in this row?

// Move pointer to start of next row: 32 - 3 = 29
@29
D=A
@ptr
M=M+D

@row_count
M=M-1
D=M
@DRAW_ROW
D;JGT      // more rows?

@MAIN
0;JMP
