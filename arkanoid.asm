STACK SEGMENT PARA STACK
    DB 64 DUP (' ')
STACK ENDS

DATA SEGMENT PARA 'DATA'

     TIME_AUX DB 0    
     GAME_ACTIVE DB 1 
     CURRENT_SCENE DB 0
     
     TEXT_PLAYER_LIVES DB '3','$'  
     TEXT_PLAYER_LIVES2 DB 'LIVES:','$' 
     TEXT_GAME_OVER_TITLE DB 'GAME OVER', '$'
     TEXT_GAME_OVER_RESTART DB 'Press R to play again', '$'
     TEXT_GAME_OVER_MAIN_MENU DB 'Press M to exit to main menu','$'
     TEXT_MAIN_MENU_TITLE DB 'MAIN MENU','$'
     TEXT_MAIN_MENU_PLAY DB 'PLAY - S KEY','$'
     TEXT_MAIN_MENU_EXIT DB 'EXIT GAME - E KEY','$'
     EXTRA_LIFE_MSG DB 'EXTRA LIFE!', '$'
     
     ; Variables para la pelota
     BALL_ORIGINAL_X DW 96h
     BALL_ORIGINAL_Y DW 5Ah
     BALL_X DW 96h                
     BALL_Y DW 5Ah                
     BALL_PREV_X DW 96h         
     BALL_PREV_Y DW 5Ah         
     BALL_SIZE DW 05h             
     BALL_VELOCITY_X DW 03h          
     BALL_VELOCITY_Y DW 02h          
     BALL_ORIGINAL_VELOCITY_X DW 03h
     BALL_ORIGINAL_VELOCITY_Y DW 02h
     
     ; Variables para la paleta
     PADDLE_X DW 84h                 
     PADDLE_Y DW 0AFh                
     PADDLE_PREV_X DW 84h         
     PADDLE_WIDTH DW 1Fh
     PADDLE_ORIGINAL_WIDTH DW 1Fh
     PADDLE_HEIGHT DW 07h 
     PADDLE_VELOCITY DW 06h
     
     LIVES DB 03h             

     ; Variables para el borde
     BORDER_X DW 0Ah   ;Posición X inicial del borde
     BORDER_Y DW 0Ah   ;Posición Y inicial del borde
     BORDER_WIDTH DW 12Ch ; (300 pixeles) Ancho del borde
     BORDER_HEIGHT DW 0B4h  ;(180 pixeles) Alto del borde
     BORDER_BOUNDS DW 6;
     
     ; Variables para bloques
     BLOCK_WIDTH DW 19h   
     BLOCK_HEIGHT DW 07h 

     ; Constantes para tipos de bloques
     BLOCK_NORMAL EQU 1      ; 1 golpe
     BLOCK_DOUBLE EQU 2      ; 2 golpes
     BLOCK_INDESTRUCTIBLE EQU 0  ; Indestructible
     BLOCK_POWERUP EQU 3     ; Power-up

     ; Constantes para power-ups
     POWERUP_NONE EQU 0
     POWERUP_EXTRA_LIFE EQU 1
     POWERUP_LONG_PADDLE EQU 2
     POWERUP_FAST_BALL EQU 3
     POWERUP_SLOW_BALL EQU 4

     ; Variable para patrón actual
     CURRENT_PATTERN DB 0
     NUM_PATTERNS DB 5

     ; Array de bloques activo
     ; Nueva estructura: X, Y, Color, Type, Hits_Remaining, Powerup_Type, Active
     BLOCKS DW 336 DUP (0)   ; 48 bloques * 7 words = 336 words

     ; Variables para power-up activo
     ACTIVE_POWERUP DB POWERUP_NONE
     POWERUP_TIMER DB 0
     
; ==============================================
     ; PATRONES CON NUEVA ESTRUCTURA
     ; ==============================================
     PATTERN_0 DW 0Ch, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1      ; Bloque 1 - Rojo (ACTIVO=1)
            DW 2Ah, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      ; Bloque 2 - Amarillo
            DW 48h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      ; Bloque 3 - Verde claro
            DW 66h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      ; Bloque 4 - Azul claro
            DW 84h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_LONG_PADDLE, 1    ; Bloque 5 - Magenta
            DW 0A2h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1       ; Bloque 6 - Cyan
            DW 0C0h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
            DW 0DEh, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
            DW 0FCh, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
            DW 11Ah, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
            DW 0Ch, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 2Ah, 15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 48h, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 66h, 15h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 84h, 15h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 0A2h, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 0C0h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 0DEh, 15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 0FCh, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 11Ah, 15h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 0Ch, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 2Ah, 1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
            DW 48h, 1Eh, 0Ah, 1     ; Bloque 23 - Verde claro
            DW 66h, 1Eh, 09h, 1     ; Bloque 24 - Azul claro
            DW 84h, 1Eh, 0Dh, 1    ; Bloque 25 - Magenta
            DW 0A2h, 1Eh, 0Bh, 1     ; Bloque 26 - Cyan
            DW 0C0h, 1Eh, 0Ch, 1     ; Bloque 27 - Rojo
            DW 0DEh, 1Eh, 0Eh, 1     ; Bloque 28 - Amarillo
            DW 0FCh, 1Eh, 0Ah, 1     ; Bloque 29 - Verde claro
            DW 11Ah, 1Eh, 09h, 1    ; Bloque 30 - Azul claro
            DW 0Ch, 27h, 0Ch, 1     ; Bloque 31 - Rojo
            DW 2Ah, 27h, 0Eh, 1     ; Bloque 32 - Amarillo
            DW 48h, 27h, 0Ah, 1     ; Bloque 33 - Verde claro
            DW 66h, 27h, 09h, 1     ; Bloque 34 - Azul claro
            DW 84h, 27h, 0Dh, 1    ; Bloque 35 - Magenta
            DW 0A2h, 27h, 0Bh, 1     ; Bloque 36 - Cyan
            DW 0C0h, 27h, 0Ch, 1     ; Bloque 37 - Rojo
            DW 0DEh, 27h, 0Eh, 1     ; Bloque 38 - Amarillo
            DW 0FCh, 27h, 0Ah, 1     ; Bloque 39 - Verde claro
            DW 11Ah, 27h, 09h, 1    ; Bloque 40 - Azul claro
            DW 0Ch, 30h, 0Ch, 1     ; Bloque 41 - Rojo
            DW 2Ah, 30h, 0Eh, 1     ; Bloque 42 - Amarillo
            DW 48h, 30h, 0Ah, 1     ; Bloque 43 - Verde claro
            DW 66h, 30h, 09h, 1     ; Bloque 44 - Azul claro
            DW 84h, 30h, 0Dh, 1    ; Bloque 45 - Magenta
            DW 0A2h, 30h, 0Bh, 1    ; Bloque 46 - Cyan
            DW 0C0h, 30h, 0Ch, 1    ; Bloque 47 - Rojo
            DW 0DEh, 30h, 0Eh, 1    ; Bloque 48 - Amarillo
            DW 0FCh, 30h, 0Ah, 1    ; Bloque 49 - Verde claro
            DW 11Ah, 30h, 09h, 1    ; Bloque 50 - Azul claro
            DW 0Ch, 39h, 0Ch, 1     ; Bloque 51 - Rojo
            DW 2Ah, 39h, 0Eh, 1     ; Bloque 52 - Amarillo
            DW 48h, 39h, 0Ah, 1     ; Bloque 53 - Verde claro
            DW 66h, 39h, 09h, 1     ; Bloque 54 - Azul claro
            DW 84h, 39h, 0Dh, 1    ; Bloque 55 - Magenta
            DW 0A2h, 39h, 0Bh, 1     ; Bloque 56 - Cyan
            DW 0C0h, 39h, 0Ch, 1     ; Bloque 57 - Rojo
            DW 0DEh, 39h, 0Eh, 1     ; Bloque 58 - Amarillo
            DW 0FCh, 39h, 0Ah, 1     ; Bloque 59 - Verde claro
            DW 11Ah, 39h, 09h, 1    ; Bloque 60 - Azul claro
     ; PATRÓN 0 - Mezcla de todos los tipos
     PATTERN_0 DW 48h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 0Ch, 0Eh, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1
               DW 84h, 0Ch, 06h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0A2h, 0Ch, 0Ch, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0C0h, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 0Ch, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 0Ch, 0Dh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 11Ah, 0Ch, 06h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 15h, 0Ah, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 66h, 15h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 15h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1
               DW 0A2h, 15h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0C0h, 15h, 0Ch, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0DEh, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 15h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 15h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 1Eh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 1Eh, 09h, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1
               DW 84h, 1Eh, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0A2h, 1Eh, 0Ch, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0C0h, 1Eh, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 1Eh, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 1Eh, 0Dh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 11Ah, 1Eh, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 27h, 0Ah, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 66h, 27h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 27h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1
               DW 0A2h, 27h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0C0h, 27h, 0Ch, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0DEh, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 27h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 27h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 30h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 30h, 09h, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1
               DW 84h, 30h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0A2h, 30h, 0Ch, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0C0h, 30h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 30h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 30h, 0Dh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 11Ah, 30h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 39h, 09h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 84h, 39h, 08h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 39h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0DEh, 39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 39h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 39h, 08h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1

     ; PATRÓN 1 - Base indestructible con power-ups arriba
     PATTERN_1 DW 48h, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 66h, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 84h, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0A2h, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0C0h, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0DEh, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0FCh, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 11Ah, 39h, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               
               DW 48h, 30h, 0Ah, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 66h, 30h, 0Bh, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 84h, 30h, 0Ch, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 0A2h, 30h, 0Dh, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 0C0h, 30h, 0Eh, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 0DEh, 30h, 0Ah, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0FCh, 30h, 0Bh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 11Ah, 30h, 0Ch, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               
               DW 48h, 27h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 27h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 84h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 27h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0C0h, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 27h, 0Ah, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 27h, 0Ch, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               
               DW 48h, 1Eh, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 66h, 1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 1Eh, 0Ah, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0A2h, 1Eh, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 1Eh, 0Ch, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0DEh, 1Eh, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 1Eh, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 1Eh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               
               DW 48h, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 15h, 0Ch, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 84h, 15h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 15h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0C0h, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 15h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 15h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               
               DW 48h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 0Ch, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 0Ch, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               
; PATRÓN 2 - Cruz con centro indestructible
     PATTERN_2 DW 84h, 1Eh, 08h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 84h, 0Ch, 0Ch, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 84h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 27h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 84h, 30h, 0Eh, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 66h, 1Eh, 09h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 48h, 1Eh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 1Eh, 0Bh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 0C0h, 1Eh, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 84h, 39h, 0Dh, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 48h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 0Ch, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 48h, 30h, 0Dh, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 0C0h, 30h, 0Eh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0DEh, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 27h, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0A2h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 1Eh, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 27h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 39h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 30h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 30h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 30h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 30h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 39h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 15h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 15h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 27h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1

     ; PATRÓN 3 - Ajedrez con filas de power-ups
     PATTERN_3 DW 48h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 0Ch, 0Ah, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 0C0h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 0Ch, 0Ah, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 66h, 15h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0A2h, 15h, 0Bh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0DEh, 15h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 15h, 0Bh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 48h, 1Eh, 0Ch, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 84h, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 1Eh, 0Ch, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 0FCh, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 27h, 0Dh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0A2h, 27h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0DEh, 27h, 0Dh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 11Ah, 27h, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 48h, 30h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 30h, 0Eh, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 0C0h, 30h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 30h, 0Eh, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 66h, 39h, 09h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0A2h, 39h, 09h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 0DEh, 39h, 09h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 39h, 09h, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 66h, 0Ch, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 0Ch, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 1Eh, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 1Eh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 1Eh, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 27h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 27h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 30h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 30h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 30h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 30h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 39h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 39h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1

     ; PATRÓN 4 - Dos torres con bloques especiales
     PATTERN_4 DW 48h, 0Ch, 0Ah, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 48h, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 48h, 1Eh, 0Ah, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 48h, 27h, 0Ah, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 48h, 30h, 0Ah, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 66h, 0Ch, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 15h, 0Bh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 66h, 1Eh, 0Bh, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 11Ah, 0Ch, 0Eh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 11Ah, 15h, 0Eh, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 11Ah, 1Eh, 0Eh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 11Ah, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 30h, 0Eh, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 0FCh, 0Ch, 0Dh, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0FCh, 15h, 0Dh, BLOCK_POWERUP, 1, POWERUP_LONG_PADDLE, 1
               DW 0FCh, 1Eh, 0Dh, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 84h, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 39h, 0Ch, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0C0h, 39h, 0Ch, BLOCK_POWERUP, 1, POWERUP_FAST_BALL, 1
               DW 0DEh, 39h, 0Ch, BLOCK_INDESTRUCTIBLE, 0, POWERUP_NONE, 1
               DW 84h, 42h, 09h, BLOCK_POWERUP, 1, POWERUP_SLOW_BALL, 1
               DW 0A2h, 42h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 42h, 09h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1
               DW 0DEh, 42h, 09h, BLOCK_POWERUP, 1, POWERUP_EXTRA_LIFE, 1
               DW 48h, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 30h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 66h, 39h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 27h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 30h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0FCh, 39h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 11Ah, 39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 0Ch, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 84h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0A2h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0C0h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               DW 0DEh, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1
               
	; Variables para sonido
	     SOUND_FREQ DW 0
	     SOUND_DURATION DB 0
	     PLAY_SOUND_FLAG DB 0

	     ; Frecuencias para diferentes sonidos
	     SND_BLOCK_NORMAL DW 1000
	     SND_BLOCK_DOUBLE DW 800
	     SND_BLOCK_POWERUP DW 1200
	     SND_BLOCK_INDESTRUCTIBLE DW 600
	     SND_PADDLE_HIT DW 500
	     SND_LOSE_LIFE DW 200
	     SND_POWERUP_ACTIVATE DW 1500

	     ; Contador de bloques
	     NUM_BLOCKS DW 48       
	     
	     ; Variables temporales para bloques
	     CURRENT_X DW 0         
	     CURRENT_Y DW 0         
	     CURRENT_COLOR DW 0     
	     CURRENT_TYPE DW 0
	     CURRENT_HITS_REMAINING DW 0
	     CURRENT_POWERUP DW 0
	     CURRENT_ACTIVE DW 0
	     
	     ; Variables para borrar bloques
	     BLOCK_TO_ERASE_X DW 0
	     BLOCK_TO_ERASE_Y DW 0
	     BLOCK_REMOVED DB 0
	     POWERUP_ACTIVATED DB 0
	     ACTIVATED_POWERUP_TYPE DW 0
	     
	     ; Variable para redibujar bloque dañado
	     REDRAW_DAMAGED_BLOCK DB 0
	     DAMAGED_BLOCK_X DW 0
	     DAMAGED_BLOCK_Y DW 0
	     DAMAGED_BLOCK_COLOR DW 0
	     
	DATA ENDS

	CODE SEGMENT PARA 'CODE'

	    MAIN PROC FAR
	    ASSUME CS:CODE,DS:DATA,SS:STACK
	    PUSH DS
	    SUB AX,AX
	    PUSH AX
	    MOV AX,DATA
	    MOV DS,AX
	    POP AX
	    POP AX
	    
	    CALL INIT_SCREEN
	    CALL DRAW_BORDER
	    CALL DRAW_ALL_BLOCKS_INIT
	    CALL DRAW_PADDLE
		
	    MOV AX, BALL_X
	    MOV BALL_PREV_X, AX
	    MOV AX, BALL_Y
	    MOV BALL_PREV_Y, AX
	    MOV AX, PADDLE_X
	    MOV PADDLE_PREV_X, AX
	    MOV BLOCK_REMOVED, 0
	    MOV REDRAW_DAMAGED_BLOCK, 0
	    MOV POWERUP_ACTIVATED, 0
	    MOV ACTIVE_POWERUP, POWERUP_NONE
		 
	    CHECK_TIME:
		
		CMP CURRENT_SCENE,00h
		JE SHOW_MAIN_MENU
		
		CMP GAME_ACTIVE,00h
		JE SHOW_GAME_OVER
		
		MOV AH,2Ch
		INT 21h
		
		CMP DL,TIME_AUX
		JE CHECK_TIME
		
		MOV TIME_AUX,DL
		
		CALL DRAW_UI            
		
		CALL ERASE_OLD_BALL
		CALL ERASE_OLD_PADDLE
		
		CALL MOVE_BALL
		CALL MOVE_PADDLE
		
		; Actualizar power-ups
		CALL UPDATE_POWERUPS
		
		; Verificar si hay bloque para borrar completamente
		CMP BLOCK_REMOVED, 1
		JNE CHECK_DAMAGED_BLOCK
		CALL ERASE_BLOCK_COMPLETELY
		MOV BLOCK_REMOVED, 0
		
	    CHECK_DAMAGED_BLOCK:
		; Verificar si hay bloque dañado para redibujar
		CMP REDRAW_DAMAGED_BLOCK, 1
		JNE CHECK_POWERUP_ACTIVATED
		CALL REDRAW_DAMAGED_BLOCK_PROC
		
	    CHECK_POWERUP_ACTIVATED:
		CMP POWERUP_ACTIVATED, 1
		JNE NO_BLOCK_CHANGES
		MOV POWERUP_ACTIVATED, 0
		
	    NO_BLOCK_CHANGES:
		CALL DRAW_BALL
		CALL DRAW_PADDLE
		
		; Mostrar power-up activo en UI
		CALL DRAW_POWERUP_UI
		
		JMP CHECK_TIME
		
		SHOW_GAME_OVER:
		    CMP GAME_ACTIVE, 00h
		    JNE SKIP_GAME_OVER_MENU
		    
		    CALL DRAW_GAME_OVER_MENU
		    
		SKIP_GAME_OVER_MENU:
		    JMP CHECK_TIME
		 
		SHOW_MAIN_MENU:
		    CALL DRAW_MAIN_MENU
		    JMP CHECK_TIME
	     
		RET
	    MAIN ENDP
	    
	    ; ==============================================
	    ; RUTINAS DE SONIDO
	    ; ==============================================
	    
	    PLAY_SOUND PROC NEAR
		CMP PLAY_SOUND_FLAG, 0
		JE NO_SOUND
		
		PUSH AX
		PUSH BX
		PUSH CX
		
		; Activar altavoz
		IN AL, 61h
		OR AL, 00000011b
		OUT 61h, AL
		
		; Configurar frecuencia
		MOV AL, 0B6h
		OUT 43h, AL
		
		MOV AX, SOUND_FREQ
		OUT 42h, AL
		MOV AL, AH
		OUT 42h, AL
		
		; Esperar duración
		MOV CX, 0FFFFh
	    SOUND_DELAY:
		LOOP SOUND_DELAY
		
		; Apagar altavoz
		IN AL, 61h
		AND AL, 11111100b
		OUT 61h, AL
		
		MOV PLAY_SOUND_FLAG, 0
		
		POP CX
		POP BX
		POP AX
		
	    NO_SOUND:
		RET
	    PLAY_SOUND ENDP
	    
	    PLAY_BLOCK_SOUND PROC NEAR
		; AL = tipo de bloque
		CMP AL, BLOCK_NORMAL
		JE PLAY_NORMAL_SOUND
		CMP AL, BLOCK_DOUBLE
		JE PLAY_DOUBLE_SOUND
		CMP AL, BLOCK_POWERUP
		JE PLAY_POWERUP_SOUND
		CMP AL, BLOCK_INDESTRUCTIBLE
		JE PLAY_INDESTRUCTIBLE_SOUND
		RET
		
	    PLAY_NORMAL_SOUND:
		MOV AX, SND_BLOCK_NORMAL
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
		
	    PLAY_DOUBLE_SOUND:
		MOV AX, SND_BLOCK_DOUBLE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
		
	    PLAY_POWERUP_SOUND:
		MOV AX, SND_BLOCK_POWERUP
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
		
	    PLAY_INDESTRUCTIBLE_SOUND:
		MOV AX, SND_BLOCK_INDESTRUCTIBLE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_BLOCK_SOUND ENDP
	    
	    PLAY_PADDLE_SOUND PROC NEAR
		MOV AX, SND_PADDLE_HIT
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_PADDLE_SOUND ENDP
	    
	    PLAY_POWERUP_ACTIVATE_SOUND PROC NEAR
		MOV AX, SND_POWERUP_ACTIVATE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_POWERUP_ACTIVATE_SOUND ENDP
	    
	    PLAY_LOSE_LIFE_SOUND PROC NEAR
		MOV AX, SND_LOSE_LIFE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_LOSE_LIFE_SOUND ENDP
	    
	; ==============================================
	    ; CARGAR PATRÓN ALEATORIO (CORREGIDO)
	    ; ==============================================
	    LOAD_RANDOM_PATTERN PROC NEAR
		MOV AH, 2Ch
		INT 21h
		
		MOV AL, DL
		XOR AH, AH
		MOV BL, NUM_PATTERNS
		DIV BL
		
		MOV CURRENT_PATTERN, AH
		
		CMP CURRENT_PATTERN, 0
		JE COPY_PATTERN_0
		CMP CURRENT_PATTERN, 1
		JE COPY_PATTERN_1
		CMP CURRENT_PATTERN, 2
		JE COPY_PATTERN_2
		CMP CURRENT_PATTERN, 3
		JE COPY_PATTERN_3
		JMP COPY_PATTERN_4
		
	    COPY_PATTERN_0:
		LEA SI, PATTERN_0
		JMP DO_COPY
		
	    COPY_PATTERN_1:
		LEA SI, PATTERN_1
		JMP DO_COPY
		
	    COPY_PATTERN_2:
		LEA SI, PATTERN_2
		JMP DO_COPY
		
	    COPY_PATTERN_3:
		LEA SI, PATTERN_3
		JMP DO_COPY
		
	    COPY_PATTERN_4:
		LEA SI, PATTERN_4
		
	    DO_COPY:
		LEA DI, BLOCKS
		MOV CX, 336          ; 48 bloques * 7 words = 336 words
		
	    COPY_LOOP:
		MOV AX, [SI]        ; Copiar word completo (CORREGIDO)
		MOV [DI], AX
		ADD SI, 2           ; Avanzar 2 bytes (CORREGIDO)
		ADD DI, 2           ; Avanzar 2 bytes (CORREGIDO)
		LOOP COPY_LOOP
		
		RET
	    LOAD_RANDOM_PATTERN ENDP
	    
	    DRAW_UI PROC NEAR
		
		MOV AH,02h         
		MOV BH,00h         
		MOV DH,03h        
		MOV DL,07h         
		INT 10h
		
		MOV AH,09h          
		LEA DX,TEXT_PLAYER_LIVES      
		INT 21h
		
		MOV AH,02h         
		MOV BH,00h         
		MOV DH,03h         
		MOV DL,01h         
		INT 10h
		
		MOV AH,09h          
		LEA DX,TEXT_PLAYER_LIVES2      
		INT 21h
	    
		RET
	    DRAW_UI ENDP
	    
	    ; ==============================================
	    ; DIBUJAR UI DE POWER-UP
	    ; ==============================================
	    DRAW_POWERUP_UI PROC NEAR
		CMP ACTIVE_POWERUP, POWERUP_NONE
		JE NO_POWERUP_TO_SHOW
		
		MOV AH, 02h
		MOV BH, 00h
		MOV DH, 01h
		MOV DL, 20h
		INT 10h
		
		 ;ÍCONO según power-up:
    ; 'L' = Vida extra (Life) - Color Rojo (0Ch)
    ; 'P' = Paleta larga (Paddle) - Color Verde (0Ah)  
    ; 'F' = Pelota rápida (Fast) - Color Amarillo (0Eh)
    ; 'S' = Pelota lenta (Slow) - Color Azul (09h)
    
		MOV AL, ACTIVE_POWERUP
		CMP AL, POWERUP_EXTRA_LIFE
		JE SHOW_EXTRA_LIFE_ICON
		CMP AL, POWERUP_LONG_PADDLE
		JE SHOW_LONG_PADDLE_ICON
		CMP AL, POWERUP_FAST_BALL
		JE SHOW_FAST_BALL_ICON
		CMP AL, POWERUP_SLOW_BALL
		JE SHOW_SLOW_BALL_ICON
		
	    SHOW_EXTRA_LIFE_ICON:
		MOV AH, 09h
		MOV AL, 'L'
		MOV BH, 00h
		MOV BL, 0Ch
		MOV CX, 1
		INT 10h
		JMP SHOW_TIMER
		
	    SHOW_LONG_PADDLE_ICON:
		MOV AH, 09h
		MOV AL, 'P'
		MOV BH, 00h
		MOV BL, 0Ah
		MOV CX, 1
		INT 10h
		JMP SHOW_TIMER
		
	    SHOW_FAST_BALL_ICON:
		MOV AH, 09h
		MOV AL, 'F'
		MOV BH, 00h
		MOV BL, 0Eh
		MOV CX, 1
		INT 10h
		JMP SHOW_TIMER
		
	    SHOW_SLOW_BALL_ICON:
		MOV AH, 09h
		MOV AL, 'S'
		MOV BH, 00h
		MOV BL, 09h
		MOV CX, 1
		INT 10h
		
	    SHOW_TIMER:
		MOV AH, 02h
		MOV BH, 00h
		MOV DH, 01h
		MOV DL, 21h
		INT 10h
		
		MOV AL, POWERUP_TIMER
		XOR AH, AH
		MOV BL, 10
		DIV BL
		
		ADD AL, '0'
		MOV AH, 0Eh
		INT 10h
		
		MOV AL, AH
		ADD AL, '0'
		MOV AH, 0Eh
		INT 10h
		
	    NO_POWERUP_TO_SHOW:
		RET
	    DRAW_POWERUP_UI ENDP
	    
	    INIT_SCREEN PROC NEAR
		MOV AH,00h
		MOV AL,13h
		INT 10h
		
		MOV AH,0Bh
		MOV BH,00h
		MOV BL,0Fh
		INT 10h
		RET
	    INIT_SCREEN ENDP
	    
	    ; ==============================================
	    ; DIBUJAR BLOQUE INDIVIDUAL
	    ; ==============================================
	    DRAW_SINGLE_BLOCK PROC NEAR
		MOV CX, CURRENT_X
		MOV DX, CURRENT_Y
		MOV BX, CURRENT_COLOR
		
		CMP CURRENT_TYPE, BLOCK_INDESTRUCTIBLE
		JNE CHECK_DAMAGED
		
		; Bloque indestructible - color gris oscuro
		MOV BL, 08h
		JMP START_DRAWING
		
	    CHECK_DAMAGED:
		CMP CURRENT_TYPE, BLOCK_DOUBLE
		JNE CHECK_POWERUP
		
		CMP CURRENT_HITS_REMAINING, 1
		JNE DRAW_NORMAL_DOUBLE
		ADD BL, 08h
		CMP BL, 10h
		JL START_DRAWING
		MOV BL, 08h
		JMP START_DRAWING
		
	    DRAW_NORMAL_DOUBLE:
		JMP START_DRAWING
		
	    CHECK_POWERUP:
		CMP CURRENT_TYPE, BLOCK_POWERUP
		JNE DRAW_NORMAL
		
		; Bloque power-up - color brillante
		MOV BL, 0Fh
		JMP START_DRAWING
		
	    DRAW_NORMAL:
		; Bloque normal - color sólido
		
	    START_DRAWING:
		MOV AH, 0Ch
		MOV AL, BL
		MOV BH, 00h
		INT 10h
		
		INC CX
		MOV AX, CX
		SUB AX, CURRENT_X
		CMP AX, BLOCK_WIDTH
		JNG START_DRAWING
		
		MOV CX, CURRENT_X
		INC DX
		MOV AX, DX
		SUB AX, CURRENT_Y
		CMP AX, BLOCK_HEIGHT
		JNG START_DRAWING
		
		RET
	    DRAW_SINGLE_BLOCK ENDP
	    
	    DRAW_ALL_BLOCKS_INIT PROC NEAR
		MOV SI, 0
		MOV BX, NUM_BLOCKS
		
	    NEXT_BLOCK_INIT:
		MOV AX, BLOCKS[SI]          ; X
		MOV CURRENT_X, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Y
		MOV CURRENT_Y, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Color
		MOV CURRENT_COLOR, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Type
		MOV CURRENT_TYPE, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Hits_remaining
		MOV CURRENT_HITS_REMAINING, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Powerup_type
		MOV CURRENT_POWERUP, AX
		ADD SI, 2
		
		MOV AX, BLOCKS[SI]          ; Active
		MOV CURRENT_ACTIVE, AX
		ADD SI, 2
		
		CMP CURRENT_ACTIVE, 0
		JE SKIP_DRAW_BLOCK_INIT
		
		PUSH SI
		PUSH BX
		CALL DRAW_SINGLE_BLOCK
		POP BX
		POP SI
		
	    SKIP_DRAW_BLOCK_INIT:
		DEC BX
		CMP BX, 0
		JNE NEXT_BLOCK_INIT
		
		RET
	    DRAW_ALL_BLOCKS_INIT ENDP
	    
	ERASE_OLD_BALL PROC NEAR
		MOV CX, BALL_PREV_X
		MOV DX, BALL_PREV_Y
		MOV SI, BALL_SIZE
		
	    ERASE_BALL_HORIZONTAL:
		MOV AH, 0Ch
		MOV AL, 00h     
		MOV BH, 00h
		INT 10h
		
		INC CX
		MOV AX, CX
		SUB AX, BALL_PREV_X
		CMP AX, SI
		JNG ERASE_BALL_HORIZONTAL
		
		MOV CX, BALL_PREV_X
		INC DX
		MOV AX, DX
		SUB AX, BALL_PREV_Y
		CMP AX, SI
		JNG ERASE_BALL_HORIZONTAL
		
		MOV AX, BALL_X
		MOV BALL_PREV_X, AX
		MOV AX, BALL_Y
		MOV BALL_PREV_Y, AX
		
		RET
	    ERASE_OLD_BALL ENDP
	    
	    ERASE_OLD_PADDLE PROC NEAR
		MOV CX, PADDLE_PREV_X
		MOV DX, PADDLE_Y
		
	    ERASE_PADDLE_HORIZONTAL:
		MOV AH, 0Ch
		MOV AL, 00h     
		MOV BH, 00h
		INT 10h
		
		INC CX
		MOV AX, CX
		SUB AX, PADDLE_PREV_X
		CMP AX, PADDLE_WIDTH
		JNG ERASE_PADDLE_HORIZONTAL
		
		MOV CX, PADDLE_PREV_X
		INC DX
		MOV AX, DX
		SUB AX, PADDLE_Y
		CMP AX, PADDLE_HEIGHT
		JNG ERASE_PADDLE_HORIZONTAL
		
		MOV AX, PADDLE_X
		MOV PADDLE_PREV_X, AX
		
		RET
	    ERASE_OLD_PADDLE ENDP
	    
	    ERASE_BLOCK_COMPLETELY PROC NEAR
        MOV CX, BLOCK_TO_ERASE_X
        MOV DX, BLOCK_TO_ERASE_Y
        
    ERASE_BLOCK_HORIZONTAL:
        MOV AH, 0Ch
        MOV AL, 00h     
        MOV BH, 00h
        INT 10h
        
        INC CX
        MOV AX, CX
        SUB AX, BLOCK_TO_ERASE_X
        CMP AX, BLOCK_WIDTH
        JNG ERASE_BLOCK_HORIZONTAL
        
        MOV CX, BLOCK_TO_ERASE_X
        INC DX
        MOV AX, DX
        SUB AX, BLOCK_TO_ERASE_Y
        CMP AX, BLOCK_HEIGHT
        JNG ERASE_BLOCK_HORIZONTAL
        
        ; Redibujar bloques superpuestos en esa área
        CALL REDRAW_BLOCKS_IN_AREA
        
        RET
    ERASE_BLOCK_COMPLETELY ENDP
    
    ; ==============================================
    ; REDIBUJAR BLOQUES EN ÁREA BORRADA
    ; ==============================================
    REDRAW_BLOCKS_IN_AREA PROC NEAR
        PUSH SI
        PUSH BX
        PUSH CX
        PUSH DX
        
        MOV SI, 0
        MOV BX, NUM_BLOCKS
        
    CHECK_NEXT_BLOCK_REDRAW:
        CMP SI, 672
        JGE DONE_REDRAW_AREA
        
        ; Verificar si el bloque está activo
        MOV AX, BLOCKS[SI+12]       ; Active
        CMP AX, 0
        JE SKIP_REDRAW_CHECK
        
        ; Obtener coordenadas del bloque actual
        MOV AX, BLOCKS[SI]          ; X
        MOV CX, AX
        MOV AX, BLOCKS[SI+2]        ; Y
        MOV DX, AX
        
        ; Verificar si este bloque se superpone con el área borrada
        ; Comparar X
        MOV AX, CX
        ADD AX, BLOCK_WIDTH
        CMP AX, BLOCK_TO_ERASE_X
        JL SKIP_REDRAW_CHECK        ; Bloque está completamente a la izquierda
        
        MOV AX, BLOCK_TO_ERASE_X
        ADD AX, BLOCK_WIDTH
        CMP CX, AX
        JG SKIP_REDRAW_CHECK        ; Bloque está completamente a la derecha
        
        ; Comparar Y
        MOV AX, DX
        ADD AX, BLOCK_HEIGHT
        CMP AX, BLOCK_TO_ERASE_Y
        JL SKIP_REDRAW_CHECK        ; Bloque está completamente arriba
        
        MOV AX, BLOCK_TO_ERASE_Y
        ADD AX, BLOCK_HEIGHT
        CMP DX, AX
        JG SKIP_REDRAW_CHECK        ; Bloque está completamente abajo
        
        ; Si llegamos aquí, hay superposición - redibujar este bloque
        MOV CURRENT_X, CX
        MOV CURRENT_Y, DX
        MOV AX, BLOCKS[SI+4]        ; Color
        MOV CURRENT_COLOR, AX
        MOV AX, BLOCKS[SI+6]        ; Type
        MOV CURRENT_TYPE, AX
        MOV AX, BLOCKS[SI+8]        ; Hits_remaining
        MOV CURRENT_HITS_REMAINING, AX
        
        PUSH SI
        PUSH BX
        CALL DRAW_SINGLE_BLOCK
        POP BX
        POP SI
        
    SKIP_REDRAW_CHECK:
        ADD SI, 14
        DEC BX
        CMP BX, 0
        JNE CHECK_NEXT_BLOCK_REDRAW
        
    DONE_REDRAW_AREA:
        POP DX
        POP CX
        POP BX
        POP SI
        RET
    REDRAW_BLOCKS_IN_AREA ENDP
	    
	    REDRAW_DAMAGED_BLOCK_PROC PROC NEAR
		CMP REDRAW_DAMAGED_BLOCK, 0
		JE SKIP_REDRAW
		
		MOV CX, DAMAGED_BLOCK_X
		MOV DX, DAMAGED_BLOCK_Y
		
	    ERASE_DAMAGED_HORIZONTAL:
		MOV AH, 0Ch
		MOV AL, 00h
		MOV BH, 00h
		INT 10h
		
		INC CX
		MOV AX, CX
		SUB AX, DAMAGED_BLOCK_X
		CMP AX, BLOCK_WIDTH
		JNG ERASE_DAMAGED_HORIZONTAL
		
		MOV CX, DAMAGED_BLOCK_X
		INC DX
		MOV AX, DX
		SUB AX, DAMAGED_BLOCK_Y
		CMP AX, BLOCK_HEIGHT
		JNG ERASE_DAMAGED_HORIZONTAL
		
		MOV CX, DAMAGED_BLOCK_X
		MOV DX, DAMAGED_BLOCK_Y
		MOV BX, DAMAGED_BLOCK_COLOR
		
		ADD BL, 08h
		CMP BL, 10h
		JL DRAW_DAMAGED_COLOR
		MOV BL, 08h
		
	    DRAW_DAMAGED_COLOR:
		MOV AH, 0Ch
		MOV AL, BL
		MOV BH, 00h
		INT 10h
		
		INC CX
		MOV AX, CX
		SUB AX, DAMAGED_BLOCK_X
		CMP AX, BLOCK_WIDTH
		JNG DRAW_DAMAGED_COLOR
		
		MOV CX, DAMAGED_BLOCK_X
		INC DX
		MOV AX, DX
		SUB AX, DAMAGED_BLOCK_Y
		CMP AX, BLOCK_HEIGHT
		JNG DRAW_DAMAGED_COLOR
		
		MOV REDRAW_DAMAGED_BLOCK, 0
		
	    SKIP_REDRAW:
		RET
	    REDRAW_DAMAGED_BLOCK_PROC ENDP
	    
	    DRAW_BORDER PROC NEAR
		MOV CX,BORDER_X
		MOV DX,BORDER_Y
		DRAW_BORDER_TOP:
		    MOV AH,0Ch
		    MOV AL,0fh
		    MOV BH,00h
		    INT 10h
		    INC CX
		    MOV AX,CX
		    SUB AX,BORDER_X
		    CMP AX,BORDER_WIDTH
		    JNG DRAW_BORDER_TOP
		
		MOV CX,BORDER_X
		MOV DX,BORDER_Y
		ADD DX,BORDER_HEIGHT
		DRAW_BORDER_BOTTOM:
		    MOV AH,0Ch
		    MOV AL,0fh     
		    MOV BH,00h
		    INT 10h
		    INC CX
		    MOV AX,CX
		    SUB AX,BORDER_X
		    CMP AX,BORDER_WIDTH
		    JNG DRAW_BORDER_BOTTOM
		
		MOV CX,BORDER_X
		MOV DX,BORDER_Y
		DRAW_BORDER_LEFT:
		    MOV AH,0Ch
		    MOV AL,0fh     
		    MOV BH,00h
		    INT 10h
		    INC DX
		    MOV AX,DX
		    SUB AX,BORDER_Y
		    CMP AX,BORDER_HEIGHT
		    JNG DRAW_BORDER_LEFT
		
		MOV CX,BORDER_X
		ADD CX,BORDER_WIDTH
		MOV DX,BORDER_Y
		DRAW_BORDER_RIGHT:
		    MOV AH,0Ch
		    MOV AL,0fh     
		    MOV BH,00h
		    INT 10h
		    INC DX
		    MOV AX,DX
		    SUB AX,BORDER_Y
		    CMP AX,BORDER_HEIGHT
		    JNG DRAW_BORDER_RIGHT
		
		RET
	    DRAW_BORDER ENDP
	    
	    DRAW_BALL PROC NEAR
		MOV CX,BALL_X
		MOV DX,BALL_Y

		DRAW_BALL_HORIZONTAL:
		    MOV AH,0Ch
		    MOV AL,0fh
		    MOV BH,00h
		    INT 10h
		    
		    INC CX
		    MOV AX,CX
		    SUB AX,BALL_X
		    CMP AX,BALL_SIZE
		    JNG DRAW_BALL_HORIZONTAL
		    
		    MOV CX,BALL_X
		    INC DX
		    MOV AX,DX
		    SUB AX,BALL_Y
		    CMP AX,BALL_SIZE
		    JNG DRAW_BALL_HORIZONTAL
		    
		RET
	    DRAW_BALL ENDP
	    
	    DRAW_PADDLE PROC NEAR
		MOV CX,PADDLE_X
		MOV DX,PADDLE_Y

		DRAW_PADDLE_HORIZONTAL:
		    MOV AH,0Ch
		    MOV AL,07h
		    MOV BH,00h
		    INT 10h
		    
		    INC CX
		    MOV AX, CX
		    SUB AX, PADDLE_X
		    CMP AX, PADDLE_WIDTH
		    JNG DRAW_PADDLE_HORIZONTAL
		
		    MOV CX, PADDLE_X
		    INC DX
		    MOV AX, DX
		    SUB AX, PADDLE_Y
		    CMP AX, PADDLE_HEIGHT 
		    JNG DRAW_PADDLE_HORIZONTAL  
		RET
	    DRAW_PADDLE ENDP
	    
	    MOVE_BALL PROC NEAR
		MOV AX,BALL_VELOCITY_X
		ADD BALL_X,AX
		
		MOV AX,BORDER_X
		ADD AX,BORDER_BOUNDS
		CMP BALL_X,AX
		JL NEG_VELOCITY_X
		
		MOV AX,BORDER_X
		ADD AX,BORDER_WIDTH
		SUB AX,BALL_SIZE
		SUB AX,BORDER_BOUNDS
		CMP BALL_X,AX
		JG NEG_VELOCITY_X
		
		MOV AX,BALL_VELOCITY_Y
		ADD BALL_Y,AX
		
		MOV AX,BORDER_Y
		ADD AX,BORDER_BOUNDS
		CMP BALL_Y,AX
		JL NEG_VELOCITY_Y
		
		MOV AX,BORDER_Y
		ADD AX,BORDER_HEIGHT
		SUB AX,BALL_SIZE
		SUB AX,BORDER_BOUNDS
		CMP BALL_Y,AX
		JG TAKES_LIVES_FROM_THE_PLAYER
		
		; Verificar colisión con la paleta
		MOV AX, BALL_X
		ADD AX, BALL_SIZE
		CMP AX, PADDLE_X
		JNG CHECK_BLOCK_COLLISION
		
		MOV AX, PADDLE_X
		ADD AX, PADDLE_WIDTH
		CMP BALL_X, AX
		JNL CHECK_BLOCK_COLLISION
		
		MOV AX, BALL_Y
		ADD AX, BALL_SIZE
		CMP AX, PADDLE_Y
		JNG CHECK_BLOCK_COLLISION
		
		MOV AX, PADDLE_Y
		ADD AX, PADDLE_HEIGHT
		CMP BALL_Y, AX
		JNL CHECK_BLOCK_COLLISION
		
		; Colisión con paleta
		CALL PLAY_PADDLE_SOUND
		JMP NEG_VELOCITY_Y
		
	    CHECK_BLOCK_COLLISION:
		CALL CHECK_COLLISION_WITH_BLOCKS
		RET
		
	    NEG_VELOCITY_X:
		NEG BALL_VELOCITY_X
		RET
		
	    NEG_VELOCITY_Y:
		NEG BALL_VELOCITY_Y
		RET
		
	    TAKES_LIVES_FROM_THE_PLAYER:
		CALL PLAY_LOSE_LIFE_SOUND
		
		DEC LIVES
		
		CALL UPDATE_TEXT_PLAYER_ONE_LIVE
		
		MOV AX,BALL_ORIGINAL_X
		MOV BALL_X,AX
		MOV AX,BALL_ORIGINAL_Y
		MOV BALL_Y,AX
		
		; Desactivar power-ups al perder vida
		CALL DEACTIVATE_POWERUP
		
		CMP LIVES,00h
		JLE GAME_OVER 
		
		RET
		
	    GAME_OVER:
		MOV LIVES,03h
		CALL UPDATE_TEXT_PLAYER_ONE_LIVE
		MOV GAME_ACTIVE,00h
		RET
		
	    MOVE_BALL ENDP
	    
	    UPDATE_TEXT_PLAYER_ONE_LIVE PROC NEAR
		XOR AX, AX
		MOV AL, LIVES
		
		ADD AL,30h
		MOV (TEXT_PLAYER_LIVES),AL
	    
		RET
	    UPDATE_TEXT_PLAYER_ONE_LIVE ENDP
	    
	    ; ==============================================
; VERIFICAR COLISIÓN CON BLOQUES (SOLUCIÓN SIMPLE)
; ==============================================

CHECK_COLLISION_WITH_BLOCKS PROC NEAR
    MOV SI, 0
    
NEXT_BLOCK_CHECK:
    ; Verificar límites del array
    CMP SI, 672
    JGE EXIT_COLLISION_CHECK
    
    ; Verificar si el bloque está activo
    MOV AX, BLOCKS[SI+12]
    CMP AX, 0
    JE CONTINUE_NEXT_BLOCK
    
    ; Obtener coordenadas
    MOV CX, BLOCKS[SI]      ; X del bloque
    MOV DX, BLOCKS[SI+2]    ; Y del bloque
    
    ; Verificar colisión X (izquierda)
    MOV AX, BALL_X
    ADD AX, BALL_SIZE
    CMP AX, CX
    JLE CONTINUE_NEXT_BLOCK
    
    ; Verificar colisión X (derecha)
    MOV AX, CX
    ADD AX, BLOCK_WIDTH
    CMP BALL_X, AX
    JGE CONTINUE_NEXT_BLOCK
    
    ; Verificar colisión Y (arriba)
    MOV AX, BALL_Y
    ADD AX, BALL_SIZE
    CMP AX, DX
    JLE CONTINUE_NEXT_BLOCK
    
    ; Verificar colisión Y (abajo)
    MOV AX, DX
    ADD AX, BLOCK_HEIGHT
    CMP BALL_Y, AX
    JGE CONTINUE_NEXT_BLOCK
    
    ; ¡HAY COLISIÓN!
    CALL PROCESS_BLOCK_HIT
    JMP EXIT_COLLISION_CHECK
    
CONTINUE_NEXT_BLOCK:
    ADD SI, 14
    JMP NEXT_BLOCK_CHECK
    
EXIT_COLLISION_CHECK:
    RET
CHECK_COLLISION_WITH_BLOCKS ENDP

; ==============================================
; PROCESAR GOLPE DE BLOQUE (PROCEDIMIENTO SEPARADO)
; ==============================================
PROCESS_BLOCK_HIT PROC NEAR
    ; Guardar posición del bloque
    MOV BLOCK_TO_ERASE_X, CX
    MOV BLOCK_TO_ERASE_Y, DX
    
    ; Obtener tipo de bloque
    MOV AX, BLOCKS[SI+6]
    MOV CURRENT_TYPE, AX
    
    ; Reproducir sonido
    PUSH SI
    MOV AL, BYTE PTR CURRENT_TYPE
    CALL PLAY_BLOCK_SOUND
    POP SI
    
    ; Verificar tipo
    CMP CURRENT_TYPE, BLOCK_INDESTRUCTIBLE
    JE HIT_INDESTRUCTIBLE
    
    CMP CURRENT_TYPE, BLOCK_POWERUP
    JE HIT_POWERUP
    
    ; Bloque normal o doble - reducir golpes
    MOV AX, BLOCKS[SI+8]
    DEC AX
    MOV BLOCKS[SI+8], AX
    
    CMP AX, 0
    JG HIT_DAMAGED
    
    ; Bloque destruido
    MOV BLOCK_REMOVED, 1
    MOV WORD PTR BLOCKS[SI+12], 0
    
    ; Verificar power-up
    MOV AX, BLOCKS[SI+10]
    CMP AX, POWERUP_NONE
    JE HIT_FINISH
    
    MOV POWERUP_ACTIVATED, 1
    MOV ACTIVATED_POWERUP_TYPE, AX
    PUSH SI
    CALL ACTIVATE_POWERUP
    POP SI
    JMP HIT_FINISH
    
HIT_DAMAGED:
    MOV AX, BLOCKS[SI]
    MOV DAMAGED_BLOCK_X, AX
    MOV AX, BLOCKS[SI+2]
    MOV DAMAGED_BLOCK_Y, AX
    MOV AX, BLOCKS[SI+4]
    MOV DAMAGED_BLOCK_COLOR, AX
    MOV REDRAW_DAMAGED_BLOCK, 1
    JMP HIT_FINISH
    
HIT_POWERUP:
    MOV BLOCK_REMOVED, 1
    MOV WORD PTR BLOCKS[SI+12], 0
    
    MOV AX, BLOCKS[SI+10]
    MOV POWERUP_ACTIVATED, 1
    MOV ACTIVATED_POWERUP_TYPE, AX
    PUSH SI
    CALL ACTIVATE_POWERUP
    POP SI
    JMP HIT_FINISH
    
HIT_INDESTRUCTIBLE:
    ; Solo rebota
    
HIT_FINISH:
    NEG BALL_VELOCITY_Y
    RET
PROCESS_BLOCK_HIT ENDP
	    
	    ; ==============================================
	    ; ACTIVAR POWER-UP
	    ; ==============================================
	    ACTIVATE_POWERUP PROC NEAR
		CALL PLAY_POWERUP_ACTIVATE_SOUND
		
		MOV AX, ACTIVATED_POWERUP_TYPE
		MOV ACTIVE_POWERUP, AL
		MOV POWERUP_TIMER, 100
		
		CMP AL, POWERUP_EXTRA_LIFE
		JE EXTRA_LIFE_POWERUP
		
		CMP AL, POWERUP_LONG_PADDLE
		JE LONG_PADDLE_POWERUP
		
		CMP AL, POWERUP_FAST_BALL
		JE FAST_BALL_POWERUP
		
		CMP AL, POWERUP_SLOW_BALL
		JE SLOW_BALL_POWERUP
		
		RET
		
	    EXTRA_LIFE_POWERUP:
		INC LIVES
		CALL UPDATE_TEXT_PLAYER_ONE_LIVE
		RET
		
	    LONG_PADDLE_POWERUP:
		MOV PADDLE_WIDTH, 30h
		RET
		
	    FAST_BALL_POWERUP:
		MOV BALL_VELOCITY_X, 05h
		MOV BALL_VELOCITY_Y, 04h
		RET
		
	    SLOW_BALL_POWERUP:
		MOV BALL_VELOCITY_X, 02h
		MOV BALL_VELOCITY_Y, 01h
		RET
	    ACTIVATE_POWERUP ENDP
	    
	    ; ==============================================
	    ; ACTUALIZAR POWER-UPS
	    ; ==============================================
	    UPDATE_POWERUPS PROC NEAR
		CMP ACTIVE_POWERUP, POWERUP_NONE
		JE NO_POWERUP_ACTIVE
		
		DEC POWERUP_TIMER
		CMP POWERUP_TIMER, 0
		JG NO_POWERUP_EXPIRE
		
		CALL DEACTIVATE_POWERUP
		
	    NO_POWERUP_EXPIRE:
	    NO_POWERUP_ACTIVE:
		RET
	    UPDATE_POWERUPS ENDP
	    
	    DEACTIVATE_POWERUP PROC NEAR
		MOV AL, ACTIVE_POWERUP
		
		CMP AL, POWERUP_LONG_PADDLE
		JE RESTORE_PADDLE
		
		CMP AL, POWERUP_FAST_BALL
		JE RESTORE_BALL_SPEED
		
		CMP AL, POWERUP_SLOW_BALL
		JE RESTORE_BALL_SPEED
		
		JMP POWERUP_DEACTIVATED
		
	    RESTORE_PADDLE:
		MOV AX, PADDLE_ORIGINAL_WIDTH
		MOV PADDLE_WIDTH, AX
		JMP POWERUP_DEACTIVATED
		
	    RESTORE_BALL_SPEED:
		MOV AX, BALL_ORIGINAL_VELOCITY_X
		MOV BALL_VELOCITY_X, AX
		MOV AX, BALL_ORIGINAL_VELOCITY_Y
		MOV BALL_VELOCITY_Y, AX
		
	    POWERUP_DEACTIVATED:
		MOV ACTIVE_POWERUP, POWERUP_NONE
		RET
	    DEACTIVATE_POWERUP ENDP
	    
MOVE_PADDLE PROC NEAR
        MOV AH, 01h
        INT 16h
        JZ EXIT_MOVE_PADDLE
        
        MOV AH, 00h
        INT 16h
        
        CMP AL,41h
        JE MOVE_PADDLE_LEFT
        CMP AL,61h
        JE MOVE_PADDLE_LEFT
        
        CMP AL,44h
        JE MOVE_PADDLE_RIGHT
        CMP AL,64h
        JE MOVE_PADDLE_RIGHT
        JMP EXIT_MOVE_PADDLE
        
        
    MOVE_PADDLE_LEFT:
        MOV AX,PADDLE_VELOCITY
        SUB PADDLE_X,AX
        
        MOV AX,BORDER_X
        ADD AX,BORDER_BOUNDS
        CMP PADDLE_X,AX 
        JL FIX_PADDLE_LEFT_POSITION
        JMP EXIT_MOVE_PADDLE
        
    FIX_PADDLE_LEFT_POSITION:
        MOV AX,BORDER_X
        ADD AX,BORDER_BOUNDS
        MOV PADDLE_X,AX
        JMP EXIT_MOVE_PADDLE
        
        
    MOVE_PADDLE_RIGHT:
        MOV AX,PADDLE_VELOCITY
        ADD PADDLE_X,AX
        
        MOV AX,BORDER_X
        ADD AX,BORDER_WIDTH
        SUB AX,PADDLE_WIDTH
        SUB AX,BORDER_BOUNDS
        CMP PADDLE_X,AX
        JG FIX_PADDLE_RIGHT_POSITION
        JMP EXIT_MOVE_PADDLE
        
    FIX_PADDLE_RIGHT_POSITION:
        MOV AX,BORDER_X
        ADD AX,BORDER_WIDTH
        SUB AX,PADDLE_WIDTH
        SUB AX,BORDER_BOUNDS
        MOV PADDLE_X,AX
        JMP EXIT_MOVE_PADDLE
    
    EXIT_MOVE_PADDLE:
        RET
    MOVE_PADDLE ENDP
    
    DRAW_GAME_OVER_MENU PROC NEAR
        CMP GAME_ACTIVE, 01h
        JE EXIT_GAME_OVER_MENU
        
        CALL INIT_SCREEN
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 08h
        MOV DL, 10h
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_GAME_OVER_TITLE
        INT 21h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 0Ah
        MOV DL, 0Ah
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_GAME_OVER_RESTART
        INT 21h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 0Ch
        MOV DL, 06h
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_GAME_OVER_MAIN_MENU
        INT 21h
        
        MOV AH, 00h
        INT 16h
        
        CMP AL, 'R'
        JE RESTART_GAME
        CMP AL, 'r'
        JE RESTART_GAME
        
        CMP AL, 'M'
        JE EXIT_TO_MAIN_MENU
        CMP AL, 'm'
        JE EXIT_TO_MAIN_MENU
        
        JMP DRAW_GAME_OVER_MENU
        
    EXIT_TO_MAIN_MENU:
        MOV GAME_ACTIVE,00h
        MOV CURRENT_SCENE,00h
        RET
        
    EXIT_GAME_OVER_MENU:
        RET
        
    RESTART_GAME:
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 08h
        MOV DL, 10h
        INT 10h
        
        MOV AH, 09h
        MOV AL, ' '
        MOV BH, 00h
        MOV BL, 00h
        MOV CX, 9
        INT 10h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 0Ah
        MOV DL, 0Ah
        INT 10h
        
        MOV AH, 09h
        MOV AL, ' '
        MOV BH, 00h
        MOV BL, 00h
        MOV CX, 21
        INT 10h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 0Ch
        MOV DL, 06h
        INT 10h
        
        MOV AH, 09h
        MOV AL, ' '
        MOV BH, 00h
        MOV BL, 00h
        MOV CX, 28
        INT 10h
        
        CALL LOAD_RANDOM_PATTERN
        
        MOV GAME_ACTIVE, 01h
        MOV LIVES, 03h
        
        MOV AX, BALL_ORIGINAL_X
        MOV BALL_X, AX
        MOV BALL_PREV_X, AX
        MOV AX, BALL_ORIGINAL_Y
        MOV BALL_Y, AX
        MOV BALL_PREV_Y, AX
        
        MOV PADDLE_X, 84h
        MOV PADDLE_PREV_X, 84h
        MOV PADDLE_WIDTH, 1Fh
        
        MOV AX, BALL_ORIGINAL_VELOCITY_X
        MOV BALL_VELOCITY_X, AX
        MOV AX, BALL_ORIGINAL_VELOCITY_Y
        MOV BALL_VELOCITY_Y, AX
        
        MOV ACTIVE_POWERUP, POWERUP_NONE
        MOV POWERUP_TIMER, 0
        
        MOV SI, 0
        MOV CX, NUM_BLOCKS
        
    RESET_BLOCKS_LOOP:
        MOV AX, BLOCKS[SI+6]        ; Type
        CMP AX, BLOCK_NORMAL
        JE SET_NORMAL_HITS
        CMP AX, BLOCK_DOUBLE
        JE SET_DOUBLE_HITS
        CMP AX, BLOCK_POWERUP
        JE SET_POWERUP_HITS
        MOV WORD PTR BLOCKS[SI+8], 0
        JMP SET_ACTIVE
        
    SET_NORMAL_HITS:
        MOV WORD PTR BLOCKS[SI+8], 1
        JMP SET_ACTIVE
        
    SET_DOUBLE_HITS:
        MOV WORD PTR BLOCKS[SI+8], 2
        JMP SET_ACTIVE
        
    SET_POWERUP_HITS:
        MOV WORD PTR BLOCKS[SI+8], 1
        
    SET_ACTIVE:
        MOV WORD PTR BLOCKS[SI+12], 1
        
        ADD SI, 14
        LOOP RESET_BLOCKS_LOOP
        
        CALL DRAW_BORDER
        CALL DRAW_ALL_BLOCKS_INIT
        CALL DRAW_PADDLE
        CALL DRAW_BALL
        CALL UPDATE_TEXT_PLAYER_ONE_LIVE
        CALL DRAW_UI
        
        RET
    DRAW_GAME_OVER_MENU ENDP
    
    DRAW_MAIN_MENU PROC NEAR
    
        CALL INIT_SCREEN
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 04h
        MOV DL, 04h
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_MAIN_MENU_TITLE
        INT 21h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 06h
        MOV DL, 04h
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_MAIN_MENU_PLAY
        INT 21h
        
        MOV AH, 02h
        MOV BH, 00h
        MOV DH, 08h
        MOV DL, 04h
        INT 10h
        
        MOV AH, 09h
        LEA DX, TEXT_MAIN_MENU_EXIT
        INT 21h
        
        MOV AH, 00h
        INT 16h
        
        CMP AL, 'S'
        JE START_GAME_FROM_MENU
        CMP AL, 's'
        JE START_GAME_FROM_MENU
        
        CMP AL, 'E'
        JE EXIT_GAME
        CMP AL, 'e'
        JE EXIT_GAME
        
        JMP DRAW_MAIN_MENU
        
    EXIT_GAME:
        MOV AH, 4Ch
        INT 21h
        
      RET
      
    START_GAME_FROM_MENU:
        CALL LOAD_RANDOM_PATTERN
        
        MOV CURRENT_SCENE, 01h
        MOV GAME_ACTIVE, 01h
        
        MOV LIVES, 03h
        MOV AX, BALL_ORIGINAL_X
        MOV BALL_X, AX
        MOV BALL_PREV_X, AX
        MOV AX, BALL_ORIGINAL_Y
        MOV BALL_Y, AX
        MOV BALL_PREV_Y, AX
        
        MOV PADDLE_X, 84h
        MOV PADDLE_PREV_X, 84h
        MOV PADDLE_WIDTH, 1Fh
        
        MOV AX, BALL_ORIGINAL_VELOCITY_X
        MOV BALL_VELOCITY_X, AX
        MOV AX, BALL_ORIGINAL_VELOCITY_Y
        MOV BALL_VELOCITY_Y, AX
        
        MOV ACTIVE_POWERUP, POWERUP_NONE
        MOV POWERUP_TIMER, 0
        
        MOV SI, 0
        MOV CX, NUM_BLOCKS
        
    ACTIVATE_BLOCKS_LOOP:
        MOV AX, BLOCKS[SI+6]        ; Type
        CMP AX, BLOCK_NORMAL
        JE SET_NORMAL_HITS2
        CMP AX, BLOCK_DOUBLE
        JE SET_DOUBLE_HITS2
        CMP AX, BLOCK_POWERUP
        JE SET_POWERUP_HITS2
        MOV WORD PTR BLOCKS[SI+8], 0
        JMP SET_ACTIVE2
        
    SET_NORMAL_HITS2:
        MOV WORD PTR BLOCKS[SI+8], 1
        JMP SET_ACTIVE2
        
    SET_DOUBLE_HITS2:
        MOV WORD PTR BLOCKS[SI+8], 2
        JMP SET_ACTIVE2
        
    SET_POWERUP_HITS2:
        MOV WORD PTR BLOCKS[SI+8], 1
        
    SET_ACTIVE2:
        MOV WORD PTR BLOCKS[SI+12], 1
        
        ADD SI, 14
        LOOP ACTIVATE_BLOCKS_LOOP
        
        CALL INIT_SCREEN
        CALL DRAW_BORDER
        CALL DRAW_ALL_BLOCKS_INIT
        CALL DRAW_PADDLE
        CALL DRAW_BALL
        CALL UPDATE_TEXT_PLAYER_ONE_LIVE
        CALL DRAW_UI
        
        RET
        
    DRAW_MAIN_MENU ENDP
            
CODE ENDS
END
