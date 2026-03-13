#include <xc.inc>

CONFIG WDT=OFF
CONFIG MCLRE = ON
CONFIG DEBUG = ON
CONFIG LVP = OFF
CONFIG FOSC = INTOSCIO_EC

PSECT resetVec,class=CODE,reloc=2, abs
ORG 0x0000
resetVec:
    goto start

PSECT code

 ;pesquisei como fazer o delay :^)
 bit_delay:
    nop
    nop
    nop
    return

start:
    bcf TRISD, 1 ;limpa TRISD[1]
escreve_J:
    ; bit 1 inicial fazendo um "mimic" (não pensei em boa traduução) do USART
    ; letra J = 01001010 na tabela ASCII
    ; 0 (stop bit) também do mimic do USART
    bsf PORTD, 1 ;1 - start bit
    call bit_delay
    bcf PORTD, 1 ;0
    call bit_delay
    bsf PORTD, 1 ;1
    call bit_delay
    bcf PORTD, 1 ;0
    call bit_delay
    bcf PORTD,1 ;0
    call bit_delay
    bsf PORTD, 1 ;1
    call bit_delay
    bcf PORTD, 1 ;0
    call bit_delay
    bsf PORTD, 1 ;1
    call bit_delay
    bcf PORTD, 1 ;0
    call bit_delay
    bcf PORTD, 1 ;0 (stop bit)
    call bit_delay

    goto escreve_J
