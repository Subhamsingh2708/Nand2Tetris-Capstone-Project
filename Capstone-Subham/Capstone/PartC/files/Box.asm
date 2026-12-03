// Box.asm for K = 26
// Starting row = 26
// Starting address = 16384 + (32 * 26) = 17216
// Width = 16 * ((26 mod 4) + 1) = 48 pixels = 3 words
// Height = 20 rows

(MAIN)
@KBD
D=M
@SET_BLACK
D;JNE

// No key pressed -> white
@0
D=A
@fill
M=D
@DRAW
0;JMP

(SET_BLACK)
// Key pressed -> black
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

// Set row counter = 20
@20
D=A
@row_count
M=D

(DRAW_ROW)
// 3 words = 48 pixels
@3
D=A
@col_count
M=D

(DRAW_COL)
// Draw one 16-pixel word
@fill
D=M

@ptr
A=M
M=D

// Move pointer to next word
@ptr
M=M+1

// Decrease column counter
@col_count
M=M-1
D=M
@DRAW_COL
D;JGT

// Move to next row
// 32 words per row - 3 words drawn = 29
@29
D=A
@ptr
D=D+M
M=D

// Decrease row counter
@row_count
M=M-1
D=M
@DRAW_ROW
D;JGT

// Finished -> check keyboard again
@MAIN
0;JMP
