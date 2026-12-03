// Box.asm
// Draw a 16x16 box starting at row 26
// Screen base address = 16384
// Row 26 address = 17216

@17216
D=A
@SCREEN
M=D

// Row 26
@SCREEN
A=M
M=-1

// Row 27
@SCREEN
A=M
D=A
@32
A=D+A
M=-1

// Row 28
@SCREEN
A=M
D=A
@64
A=D+A
M=-1

// Row 29
@SCREEN
A=M
D=A
@96
A=D+A
M=-1

// Row 30
@SCREEN
A=M
D=A
@128
A=D+A
M=-1

// Row 31
@SCREEN
A=M
D=A
@160
A=D+A
M=-1

// Row 32
@SCREEN
A=M
D=A
@192
A=D+A
M=-1

// Row 33
@SCREEN
A=M
D=A
@224
A=D+A
M=-1

// Row 34
@SCREEN
A=M
D=A
@256
A=D+A
M=-1

// Row 35
@SCREEN
A=M
D=A
@288
A=D+A
M=-1

// Row 36
@SCREEN
A=M
D=A
@320
A=D+A
M=-1

// Row 37
@SCREEN
A=M
D=A
@352
A=D+A
M=-1

// Row 38
@SCREEN
A=M
D=A
@384
A=D+A
M=-1

// Row 39
@SCREEN
A=M
D=A
@416
A=D+A
M=-1

// Row 40
@SCREEN
A=M
D=A
@448
A=D+A
M=-1

// Row 41
@SCREEN
A=M
D=A
@480
A=D+A
M=-1

(END)
@END
0;JMP
