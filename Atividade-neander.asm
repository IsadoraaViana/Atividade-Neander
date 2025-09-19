;---------------------------------------------------
; Programa: multiplicação de dois números
; Autor: Isadora Maria Viana dos Santos
; Data: 19/09/2025
;---------------------------------------------------
ORG 0

; Entradas de dados
IN 0              ; Pede o primeiro numero
STA NUM1          ; Armazena em NUM1

IN 0              ; Pede o segundo numero (contador)
STA NUM2          ; Armazena em NUM2

LDA ZERO          ; Carrega 0 no acumulador
STA RES           ; Inicia a variavel de resultado com 0

LDA NUM2          ; Carrega o segundo numero no acumulador
STA CONT          ; Inicia o contador com o valor de NUM2

MULT_LOOP:
    LDA CONT      ; Carrega o valor do contador no acumulador
    SUB UM        ; Decrementa o contador (subtrai 1)
    STA CONT      ; Salva o novo valor do contador

    JN MULT_END   ; Se o resultado for negativo (contador <= 0), pula para o fim

    LDA RES       ; Carrega o resultado atual
    ADD NUM1      ; Soma o primeiro numero
    STA RES       ; Salva o novo resultado

    JMP MULT_LOOP ; Volta para o inicio do loop

MULT_END:
    LDA RES
    OUT 0         ; Mostra o resultado no visor
    HLT           ; Termina o programa

; Variaveis
ZERO: DB 0
UM:   DB 1
NUM1: DB 0
NUM2: DB 0
RES:  DB 0
CONT: DB 0