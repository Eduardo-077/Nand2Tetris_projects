// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Fill.asm

// Runs an infinite loop that listens to the keyboard input. 
// When a key is pressed (any key), the program blackens the screen,
// i.e. writes "black" in every pixel. When no key is pressed, 
// the screen should be cleared.

//// Replace this comment with your code.
(RESTART)
    @KBD
    D=M
    @SET_BLACK
    D;JGT   //KBD > 0, pula pra colocar preto

    @cor
    M=0     //cor = branco (0)
    @DRAW
    0;JMP

(SET_BLACK)
    @cor
    M=-1    // cor = preto(-1)

(DRAW)
    @8191   // Numero de registradores da tela (menos 1)
    D=A
    @i
    M=D     // i = 8191 (ncontador para percorrer a tela)

(DRAW_LOOP)
    @i
    D=M
    @pos    // variavel endereco atual
    M=D
    @SCREEN
    D=A
    @pos
    M=M+D   // pos = SCREEN + i (aonde e para ser pintado)

    @cor
    D=M     //pegar a cor ja definida
    @pos
    A=M     //A vai apontar para a posicao da tela
    M=D

    @i
    MD=M-1  //i = i - 1 e guarda em D
    @DRAW_LOOP
    D;JGE   //se i >= 0 continua pintando

    @RESTART
    0;JMP

