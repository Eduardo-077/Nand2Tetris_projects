// This file is part of www.nand2tetris.org
// and the book "The Elements of Computing Systems"
// by Nisan and Schocken, MIT Press.
// File name: projects/4/Mult.asm

// Multiplies R0 and R1 and stores the result in R2.
// (R0, R1, R2 refer to RAM[0], RAM[1], and RAM[2], respectively.)
// The algorithm is based on repetitive addition.

// Inicialização
@R2
M=0

@R1
D=M
@n
M=D

(LOOP)
    // Condição de parada
    @n
    D=M
    @END
    D;JEQ 
    
    // SOMA: R2 = R2 + R0
    @R0      // Você precisa dizer ao A para olhar para o R0
    D=M      // Agora o D tem o valor de R0
    @R2
    M=D+M    // Soma o D (R0) no R2
    
    // Decrementa contador
    @n
    M=M-1
    
    @LOOP
    0;JMP
    
(END)
    @END
    0;JMP