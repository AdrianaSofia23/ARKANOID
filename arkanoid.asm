STACK SEGMENT PARA STACK
    DB 64 DUP (' ')
STACK ENDS

DATA SEGMENT PARA 'DATA'

     TIME_AUX DB 0                          ;variable used when checking if the time has changed
     GAME_ACTIVE DB 1                       ;IS THE GAME ACTIVE? (1-> YES)
     CURRENT_SCENE DB 0                     ;the index of the current scene (0-> main menu, 1-> game)
     
     CURRENT_LEVEL DB 1                     ;Current level (starts at 1)                     
     MAX_LEVEL DB 2                         ;Maximum number of levels
     
     TEXT_PLAYER_LIVES DB '3','$'  
     TEXT_PLAYER_LIVES2 DB 'LIVES:','$' 
     TEXT_LEVEL DB 'LEVEL:','$'          
     TEXT_LEVEL_NUM DB '1','$'           
     TEXT_GAME_OVER_TITLE DB 'GAME OVER', '$'
     TEXT_GAME_OVER_RESTART DB 'Press R to play again', '$'
     TEXT_GAME_OVER_MAIN_MENU DB 'Press M to exit to main menu','$'
     TEXT_MAIN_MENU_TITLE DB 'MAIN MENU','$'
     TEXT_MAIN_MENU_PLAY DB 'PLAY - S KEY','$'
     TEXT_MAIN_MENU_EXIT DB 'EXIT GAME - E KEY','$'
     TEXT_VICTORY_TITLE DB 'VICTORY!','$'              
     TEXT_VICTORY_MSG DB 'You completed all levels!','$'  
     TEXT_NEXT_LEVEL_VICTORY DB 'LEVEL COMPLETE!','$' 
     TEXT_NEXT_LEVEL DB 'NEXT LEVEL - N KEY','$'

     BALL_ORIGINAL_X DW 96h                      ;X position of the ball on the beginning of the game
     BALL_ORIGINAL_Y DW 60h                      ;Y position of the ball on the beginning of the game
     BALL_X DW 96h                               ;current X position (column) of the ball
     BALL_Y DW 60h                               ;current Y position (line) of the ball
     BALL_PREV_X DW 96h                          ;Previous X position (to delete)
     BALL_PREV_Y DW 60h                          ;Previous Y position (to delete)
     BALL_SIZE DW 05h                            ;Size of the ball (how many pixeles does the ball have in widt and height)
     BALL_VELOCITY_X DW 03h                      ;Current horizontal speed
     BALL_VELOCITY_Y DW 02h                      ;Current vertical speed
     BALL_ORIGINAL_VELOCITY_X DW 03h             ;Original horizontal speed
     BALL_ORIGINAL_VELOCITY_Y DW 02h             ;Original vertical speed
     

     PADDLE_X DW 84h                             ;X position of the paddle         
     PADDLE_Y DW 0AFh                            ;Y position of the paddle          
     PADDLE_PREV_X DW 84h                        ;Previous X position (to delete)      
     PADDLE_WIDTH DW 1Fh                         ;Current width of the paddle
     PADDLE_ORIGINAL_WIDTH DW 1Fh                ;Original width of the paddle     
     PADDLE_HEIGHT DW 07h                        ;Height of the paddle
     PADDLE_VELOCITY DW 06h                      ;Speed of the paddle
     
     LIVES DB 03h                                ;Number of player lives

     BORDER_X DW 0Ah                              ;Initial X position of the border
     BORDER_Y DW 0Ah                              ;Initial Y position of the border
     BORDER_WIDTH DW 12Ch                         ;Width of the border (300 pixels)
     BORDER_HEIGHT DW 0B4h                        ;Height of the border (180 pixels)
     BORDER_BOUNDS DW 6                           ;Border limits
     
     BLOCK_WIDTH DW 19h                           ;Width of each block (25 pixels)
     BLOCK_HEIGHT DW 07h                          ;Height of each block (7 pixels)


     BLOCK_NORMAL EQU 1                           ;Normal block (1 hit)
     BLOCK_DOUBLE EQU 2                           ;Double block (2 hits)
     BLOCK_POWERUP EQU 3                          ;Block with power-up

     POWERUP_NONE EQU 0                            ;No power-up
     POWERUP_EXTRA_LIFE EQU 1                      ;Extra life power-up
     POWERUP_LONG_PADDLE EQU 2                     ;Long paddle power-up
     POWERUP_FAST_BALL EQU 3                       ;Fast ball power-up
     POWERUP_SLOW_BALL EQU 4                       ;Slow ball power-up


     
     BLOCKS DW 420 DUP (0)                         ;60 Blocks * 7 words = 420 words

  
     ACTIVE_POWERUP DB POWERUP_NONE                ; Currently active power-up
     POWERUP_TIMER DB 0                            ; Power-up duration counter
     
     
     PATTERN_0 DW 0Ch,  0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1      
               DW 2Ah,  0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 48h,  0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 66h,  0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 84h,  0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_LONG_PADDLE, 1     
               DW 0A2h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 0C0h, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 0DEh, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_EXTRA_LIFE, 1      
               DW 0FCh, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 11Ah, 0Ch, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1            
               DW 0Ch,  15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1            
               DW 2Ah,  15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1            
               DW 48h,  15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_LONG_PADDLE, 1  
               DW 66h,  15h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 84h,  15h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0A2h, 15h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0C0h, 15h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0DEh, 15h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0FCh, 15h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 11Ah, 15h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0Ch,  1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1  
               DW 2Ah,  1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 48h,  1Eh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 66h,  1Eh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 84h,  1Eh, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0A2h, 1Eh, 0Bh, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1    
               DW 0C0h, 1Eh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0DEh, 1Eh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0FCh, 1Eh, 0Ah, BLOCK_NORMAL, 1, POWERUP_LONG_PADDLE, 1  
               DW 11Ah, 1Eh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0Ch,  27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 2Ah,  27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 48h,  27h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 66h,  27h, 09h, BLOCK_NORMAL, 1, POWERUP_SLOW_BALL, 1    
               DW 84h,  27h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0A2h, 27h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1      
               DW 0C0h, 27h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0DEh, 27h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0FCh, 27h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 11Ah, 27h, 09h, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1    
               DW 0Ch,  30h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 2Ah,  30h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 48h,  30h, 0Ah, BLOCK_NORMAL, 1, POWERUP_EXTRA_LIFE, 1     
               DW 66h,  30h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 84h,  30h, 0Dh, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0A2h, 30h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0C0h, 30h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0DEh, 30h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0FCh, 30h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 11Ah, 30h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0Ch,  39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_LONG_PADDLE, 1   
               DW 2Ah,  39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 48h,  39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 66h,  39h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 84h,  39h, 0Dh, BLOCK_NORMAL, 1, POWERUP_SLOW_BALL, 1    
               DW 0A2h, 39h, 0Bh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0C0h, 39h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0DEh, 39h, 0Eh, BLOCK_NORMAL, 1, POWERUP_LONG_PADDLE, 1    
               DW 0FCh, 39h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 11Ah, 39h, 09h, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1    



     PATTERN_1 DW 1Eh,  10h, 07h, BLOCK_DOUBLE, 2, POWERUP_FAST_BALL, 1    
               DW 39h,  10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1 
               DW 54h,  10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 6Fh,  10h, 07h, BLOCK_DOUBLE, 2, POWERUP_LONG_PADDLE, 1    
               DW 0A8h, 10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      
               DW 0C3h, 10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 0DEh, 10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 0F9h, 10h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 1Eh,  19h, 0Eh, BLOCK_NORMAL, 1, POWERUP_SLOW_BALL, 1
               DW 39h,  19h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 54h,  19h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 6Fh,  19h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0A8h, 19h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0C3h, 19h, 09h, BLOCK_NORMAL, 1, POWERUP_EXTRA_LIFE, 1  
               DW 0DEh, 19h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 0F9h, 19h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 1Eh,  22h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1  
               DW 39h,  22h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 54h,  22h, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 6Fh,  22h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0A8h, 22h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0C3h, 22h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0DEh, 22h, 0Ch, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1   
               DW 0F9h, 22h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 1Eh,  2Bh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 39h,  2Bh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 54h,  2Bh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 6Fh,  2Bh, 0Ah, BLOCK_NORMAL, 1, POWERUP_EXTRA_LIFE, 1    
               DW 0A8h, 2Bh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0C3h, 2Bh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0DEh, 2Bh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0F9h, 2Bh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 1Eh,  34h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 39h,  34h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1      
               DW 54h,  34h, 0Ch, BLOCK_NORMAL, 1, POWERUP_FAST_BALL, 1     
               DW 6Fh,  34h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0A8h, 34h, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0C3h, 34h, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1    
               DW 0DEh, 34h, 0Ch, BLOCK_NORMAL, 1, POWERUP_SLOW_BALL, 1     
               DW 0F9h, 34h, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1      
               DW 1Eh,  3Dh, 0Eh, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 39h,  3Dh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1      
               DW 54h,  3Dh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 6Fh,  3Dh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1   
               DW 0A8h, 3Dh, 0Eh, BLOCK_NORMAL, 1, POWERUP_EXTRA_LIFE, 1     
               DW 0C3h, 3Dh, 09h, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0DEh, 3Dh, 0Ch, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 0F9h, 3Dh, 0Ah, BLOCK_NORMAL, 1, POWERUP_NONE, 1     
               DW 1Eh,  46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      
               DW 39h,  46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      
               DW 54h,  46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      
               DW 6Fh,  46h, 07h, BLOCK_DOUBLE, 2, POWERUP_LONG_PADDLE, 1    
               DW 0A8h, 46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1      
               DW 0C3h, 46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1 
               DW 0DEh, 46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1    
               DW 0F9h, 46h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1    
               DW 6Fh,  56h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 8Ah,  56h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  
               DW 0A5h, 56h, 07h, BLOCK_DOUBLE, 2, POWERUP_SLOW_BALL, 1  
               DW 0C0h, 56h, 07h, BLOCK_DOUBLE, 2, POWERUP_NONE, 1  


             NUM_BLOCKS DW 60                          ; Total number of blocks          


	     SOUND_FREQ DW 0                           ;Frequency of the sound to be played 
	     SOUND_DURATION DB 0                       ;Duration of the sound
	     PLAY_SOUND_FLAG DB 0                      ;Flag to activate sound (0=no, 1=yes)

;        Frequencies for different sounds

	     SND_BLOCK_NORMAL DW 1000
	     SND_BLOCK_DOUBLE DW 800
	     SND_BLOCK_POWERUP DW 1200
	     SND_PADDLE_HIT DW 500
	     SND_LOSE_LIFE DW 200
	     SND_POWERUP_ACTIVATE DW 1500    
	     
;        Temporary variables for Blocks	  

	     CURRENT_X DW 0         
	     CURRENT_Y DW 0         
	     CURRENT_COLOR DW 0     
	     CURRENT_TYPE DW 0
	     CURRENT_HITS_REMAINING DW 0       
	     CURRENT_POWERUP DW 0
	     CURRENT_ACTIVE DW 0
	     
;        Variables for deleting Blocks	  

	     BLOCK_TO_ERASE_X DW 0                     
	     BLOCK_TO_ERASE_Y DW 0                     
	     BLOCK_REMOVED DB 0                        ; Flag: block was removed

	     POWERUP_ACTIVATED DB 0                    ; Flag: power-up was activated
	     ACTIVATED_POWERUP_TYPE DW 0                
	     
;       Variables for redrawing damaged blocks

	     REDRAW_DAMAGED_BLOCK DB 0                  ; Flag: damaged block must be redrawn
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

;     Game initialization 

	    CALL INIT_SCREEN
	    CALL DRAW_BORDER
	    CALL DRAW_ALL_BLOCKS_INIT
	    CALL DRAW_PADDLE
		
;     Initialize previous positions

	    MOV AX, BALL_X
	    MOV BALL_PREV_X, AX
	    MOV AX, BALL_Y
	    MOV BALL_PREV_Y, AX
	    MOV AX, PADDLE_X
	    MOV PADDLE_PREV_X, AX

;      Initialize flags  

	    MOV BLOCK_REMOVED, 0                    ;No blocks removed
	    MOV REDRAW_DAMAGED_BLOCK, 0             ;No damaged blocks to redraw
	    MOV POWERUP_ACTIVATED, 0                ;No power-ups activated
	    MOV ACTIVE_POWERUP, POWERUP_NONE        ;No active power-up
       

;           main game loop		 
	    CHECK_TIME:
		; check current scene 
		    CMP CURRENT_SCENE,00h
		    JE SHOW_MAIN_MENU
    
		    CMP GAME_ACTIVE,00h
		    JE SHOW_GAME_OVER
    
		    MOV AH,2Ch
		    INT 21h
		    
	        ;  time control 
		    CMP DL,TIME_AUX
		    JE CHECK_TIME
    
		    MOV TIME_AUX,DL
    
		    CALL DRAW_UI            
    
		    CALL ERASE_OLD_BALL
		    CALL ERASE_OLD_PADDLE
    
		    CALL MOVE_BALL
		    CALL MOVE_PADDLE
    
		    CALL CHECK_WIN_CONDITION
    
		    CALL UPDATE_POWERUPS
		     
;                   check for blocks to delete 
		    CMP BLOCK_REMOVED, 1
		    JNE CHECK_DAMAGED_BLOCK
		    CALL ERASE_BLOCK_COMPLETELY
		    MOV BLOCK_REMOVED, 0
    
	        CHECK_DAMAGED_BLOCK:
;                   check for damaged blocks to redraw
		        CMP REDRAW_DAMAGED_BLOCK, 1
		        JNE CHECK_POWERUP_ACTIVATED
		        CALL REDRAW_DAMAGED_BLOCK_PROC
    
	        CHECK_POWERUP_ACTIVATED:
		        CMP POWERUP_ACTIVATED, 1
		        JNE NO_BLOCK_CHANGES
		        MOV POWERUP_ACTIVATED, 0
    
	        NO_BLOCK_CHANGES:
;                    draw elements in new positions
		        CALL DRAW_BALL
		        CALL DRAW_PADDLE
    
;                   Show active power-up in UI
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
	    
	    
	    PLAY_SOUND PROC NEAR
		    CMP PLAY_SOUND_FLAG, 0
		    JE NO_SOUND
    
		    PUSH AX
		    PUSH BX
		    PUSH CX
    
		    ; Turn on speaker
		    IN AL, 61h
		    OR AL, 00000011b
		    OUT 61h, AL
    
		    ; Set frequency
		    MOV AL, 0B6h
		    OUT 43h, AL
    
		    MOV AX, SOUND_FREQ    ; (1193180/freq)
		    OUT 42h, AL
		    MOV AL, AH
		    OUT 42h, AL
    
		    ; Wait duration
		    MOV CX, 0FFFFh
	            	SOUND_DELAY:
		    LOOP SOUND_DELAY
    
		    ; Turn off speaker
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
	    
;          Sound when hitting blocks	    
	    PLAY_BLOCK_SOUND PROC NEAR
		    ; AL = type of the  Block
		    CMP AL, BLOCK_NORMAL
		    JE PLAY_NORMAL_SOUND
		    CMP AL, BLOCK_DOUBLE
		    JE PLAY_DOUBLE_SOUND
		    CMP AL, BLOCK_POWERUP
		    JE PLAY_POWERUP_SOUND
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
		
	    PLAY_BLOCK_SOUND ENDP
	    
;           Sound when hitting the paddle

	    PLAY_PADDLE_SOUND PROC NEAR
		MOV AX, SND_PADDLE_HIT
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_PADDLE_SOUND ENDP
	    
;          Sound when activating power-ups	    
	    PLAY_POWERUP_ACTIVATE_SOUND PROC NEAR
		MOV AX, SND_POWERUP_ACTIVATE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_POWERUP_ACTIVATE_SOUND ENDP
	    
;          Sound when losing lives	    
	    PLAY_LOSE_LIFE_SOUND PROC NEAR
		MOV AX, SND_LOSE_LIFE
		MOV SOUND_FREQ, AX
		MOV PLAY_SOUND_FLAG, 1
		CALL PLAY_SOUND
		RET
	    PLAY_LOSE_LIFE_SOUND ENDP
	    

	    CHECK_WIN_CONDITION PROC NEAR
		 PUSH SI
		 PUSH CX
		
		 MOV SI, 0                                                     ;Index of the first block
		 MOV CX, NUM_BLOCKS
		 
;            Verify that all blocks were destroyed		
	      CHECK_NEXT_BLOCK_WIN:
		; Check if the Block is active
		 MOV AX, BLOCKS[SI+12]                                         ;Active flag
		 CMP AX, 1
		 JE BLOCKS_REMAINING         
		
		 ADD SI, 14
		 LOOP CHECK_NEXT_BLOCK_WIN
		
		 ; If all blocks were destroyed, proceed to the next level.
		 CALL NEXT_LEVEL
		
	     BLOCKS_REMAINING:
	   	 POP CX
		 POP SI
		 RET
	    CHECK_WIN_CONDITION ENDP
    
    
	    NEXT_LEVEL PROC NEAR
	    	; Increase level first
	    	INC CURRENT_LEVEL
	    	
	    	; Update level UI
	    	MOV AL, CURRENT_LEVEL
	    	ADD AL, '0'
	    	MOV TEXT_LEVEL_NUM, AL
	    	
	    	; Check if the entire game has been won
	    	MOV AL, CURRENT_LEVEL
	    	CMP AL, MAX_LEVEL
	    	JG GAME_COMPLETED	
	    	
	    	CALL SHOW_LEVEL_COMPLETE_MSG
	    	
;                   check if user returned to menu 
	    	CMP CURRENT_SCENE, 00h
	    	JE EXIT_LEVEL_TO_MENU
	    	
;                   load next level pattern		
	    	CALL LOAD_LEVEL
	    	
	    	; Reset ball
	    	MOV AX, BALL_ORIGINAL_X
	    	MOV BALL_X, AX
	    	MOV BALL_PREV_X, AX
	    	MOV AX, BALL_ORIGINAL_Y
	    	MOV BALL_Y, AX
	    	MOV BALL_PREV_Y, AX
	    	
	    	; Reset ball speed
	    	MOV AX, BALL_ORIGINAL_VELOCITY_X
	    	MOV BALL_VELOCITY_X, AX
	    	MOV AX, BALL_ORIGINAL_VELOCITY_Y
	    	MOV BALL_VELOCITY_Y, AX
	    	
	    	; Reset paddle
	    	MOV PADDLE_X, 84h
	    	MOV PADDLE_PREV_X, 84h
	    	MOV AX, PADDLE_ORIGINAL_WIDTH
	    	MOV PADDLE_WIDTH, AX
	    	
	    	; Disable power-ups
	    	MOV ACTIVE_POWERUP, POWERUP_NONE
	    	MOV POWERUP_TIMER, 0
	    	
	    	; Redraw everything
	    	CALL INIT_SCREEN
	    	CALL DRAW_BORDER
	    	CALL DRAW_ALL_BLOCKS_INIT
	    	CALL DRAW_PADDLE
	    	CALL DRAW_BALL
	    	CALL DRAW_UI
	    	
	    	;  Return to the main loop
	    	MOV GAME_ACTIVE, 01h
	    	
	        EXIT_LEVEL_TO_MENU:
	    	RET
	    	
	        GAME_COMPLETED:
	    	CALL SHOW_VICTORY_SCREEN
	    	RET
	    NEXT_LEVEL ENDP
        
	    LOAD_LEVEL PROC NEAR
		    MOV AL, CURRENT_LEVEL
		    
;           determine which pattern to load
		    CMP AL, 1
		    JE LOAD_LEVEL_1
		    CMP AL, 2
		    JE LOAD_LEVEL_2
		    RET
		    
	        LOAD_LEVEL_1:
		       LEA SI, PATTERN_0
		       JMP COPY_PATTERN
	    
	        LOAD_LEVEL_2:
		       LEA SI, PATTERN_1
		       JMP COPY_PATTERN
		    
		    
	   	    COPY_PATTERN:
;               Copy pattern to the array blocks	   	
		    	LEA DI, BLOCKS
		    	MOV CX, 420          ; 60 Blocks * 7 words = 420 words
		    
	        COPY_LOOP:
		        MOV AX, [SI]
		        MOV [DI], AX
		        ADD SI, 2
		        ADD DI, 2
		        LOOP COPY_LOOP
		    
		    RET
	    LOAD_LEVEL ENDP
    

           SHOW_LEVEL_COMPLETE_MSG PROC NEAR
	        
	        CALL INIT_SCREEN
	        
	        ;Show title of level completed
	        MOV AH, 02h
	        MOV BH, 00h
	        MOV DH, 08h
	        MOV DL, 0Ch
	        INT 10h
	        
	        MOV AH, 09h
	        LEA DX, TEXT_NEXT_LEVEL_VICTORY 
	        INT 21h
    
	        ; Show option to go to the next level
	        MOV AH, 02h
	        MOV BH, 00h
	        MOV DH, 0Ah
	        MOV DL, 0Ah
	        INT 10h
	        
	        MOV AH, 09h
	        LEA DX, TEXT_NEXT_LEVEL
	        INT 21h
    
	        ;Show option to return to menu
	        MOV AH, 02h
	        MOV BH, 00h
	        MOV DH, 0Ch
	        MOV DL, 06h
	        INT 10h
	        
	        MOV AH, 09h
	        LEA DX, TEXT_GAME_OVER_MAIN_MENU
	        INT 21h
	       
	        ; Wait for user input
	        WAIT_FOR_INPUT:
	    	MOV AH, 00h
	    	INT 16h
	    	
	    	CMP AL, 'M'
	    	JE EXIT_TO_MAIN_MENU_FROM_LEVEL
	    	CMP AL, 'm'
	    	JE EXIT_TO_MAIN_MENU_FROM_LEVEL
	    	
	    	CMP AL, 'N'
	    	JE EXIT_PROCEDURE 
	    	CMP AL, 'n'
	    	JE EXIT_PROCEDURE
	    	
	    	JMP WAIT_FOR_INPUT
	    	
	        EXIT_TO_MAIN_MENU_FROM_LEVEL:
	            MOV GAME_ACTIVE, 00h
	            MOV CURRENT_SCENE, 00h
	            ; Reset level when returning to the menu
	            MOV CURRENT_LEVEL, 1
	            MOV AL, '1'
	            MOV TEXT_LEVEL_NUM, AL
	            RET
        
	        EXIT_PROCEDURE:
	            RET
	    SHOW_LEVEL_COMPLETE_MSG ENDP

        SHOW_VICTORY_SCREEN PROC NEAR
            CALL INIT_SCREEN
            
            ; Show title
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 08h
            MOV DL, 0Fh
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_VICTORY_TITLE
            INT 21h
            
            ;Show message
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 0Ah
            MOV DL, 06h
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_VICTORY_MSG
            INT 21h
            
            ; Show option to return to menu
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 0Ch
            MOV DL, 06h
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_GAME_OVER_MAIN_MENU
            INT 21h
            
            
            WAIT_VICTORY_KEY:
                MOV AH, 00h
                INT 16h
                
                CMP AL, 'M'
                JE EXIT_TO_MENU_VICTORY
                CMP AL, 'm'
                JE EXIT_TO_MENU_VICTORY
                
                JMP WAIT_VICTORY_KEY
                
            EXIT_TO_MENU_VICTORY:
                MOV CURRENT_LEVEL, 1        ;  Reset to level 1
                MOV CURRENT_SCENE, 00h      ;  Return to menu
                MOV GAME_ACTIVE, 00h
                RET
        SHOW_VICTORY_SCREEN ENDP
	        
	    DRAW_UI PROC NEAR
		;   Show player's number of lives
		    MOV AH,02h         
		    MOV BH,00h         
		    MOV DH,00h        
		    MOV DL,07h         
		    INT 10h
		    
		    MOV AH,09h          
		    LEA DX,TEXT_PLAYER_LIVES      
		    INT 21h

		;   Show lives title
		    MOV AH,02h         
		    MOV BH,00h         
		    MOV DH,00h         
		    MOV DL,01h         
		    INT 10h
		    
		    MOV AH,09h          
		    LEA DX,TEXT_PLAYER_LIVES2      
		    INT 21h

        ;   Show level title
            MOV AH,02h         
		    MOV BH,00h         
		    MOV DH,00h         
		    MOV DL,0Fh         
		    INT 10h
		    
		    MOV AH,09h          
		    LEA DX,TEXT_LEVEL                   
		    INT 21h

        ;   Show level
            MOV AH,02h         
		    MOV BH,00h         
		    MOV DH,00h         
		    MOV DL,15h         
		    INT 10h
		    
		    MOV AH,09h          
		    LEA DX,TEXT_LEVEL_NUM   
		    INT 21h
    
		 RET
	    DRAW_UI ENDP
	    
	    DRAW_POWERUP_UI PROC NEAR
		    CMP ACTIVE_POWERUP, POWERUP_NONE
		    JE NO_POWERUP_TO_SHOW
		    
		    MOV AH, 02h
		    MOV BH, 00h
		    MOV DH, 00h
		    MOV DL, 20h
		    INT 10h
		    
	        ; Icon according to power-up:
            ; ‘L’ = Extra life (Life) - Red color (0Ch)
            ; ‘P’ = Long paddle (Paddle) - Green color (0Ah)  
            ; ‘F’ = Fast ball (Fast) - Yellow color (0Eh)
            ; ‘S’ = Slow ball - Blue color (09h)
        
            ; DETERMINE WHICH ICON TO SHOW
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
		      MOV DH, 00h
		      MOV DL, 21h
		      INT 10h
		    
		    MOV AL, POWERUP_TIMER              ;Get timer value 
		    XOR AH, AH                         ;AX = AL (clear upper part)
		    MOV BL, 10
		    
		    DIV BL
		    
            ;  SHOW TENS			
		    ADD AL, '0'
		    MOV AH, 0Eh
		    INT 10h
		    
			; SHOW UNITS 
		    MOV AL, AH
		    ADD AL, '0'
		    MOV AH, 0Eh
		    INT 10h
		    
	        NO_POWERUP_TO_SHOW:
		    RET
	    DRAW_POWERUP_UI ENDP
	    
		;Initialize graphics mode
	    INIT_SCREEN PROC NEAR
		    MOV AH,00h
		    MOV AL,13h
		    INT 10h
		    
		    MOV AH,0Bh
		    MOV BH,00h
		    MOV BL,00h                       ;Black background
		    INT 10h
		    RET
	    INIT_SCREEN ENDP
	    
	    DRAW_SINGLE_BLOCK PROC NEAR
		    MOV CX, CURRENT_X
		    MOV DX, CURRENT_Y
		    MOV BX, CURRENT_COLOR
		    
		    
	        CHECK_DAMAGED:
		        CMP CURRENT_TYPE, BLOCK_DOUBLE
		        JNE CHECK_POWERUP
		        
				; CHECK IF THE DOUBLE BLOCK IS DAMAGED
		        CMP CURRENT_HITS_REMAINING, 1       ; Does it still have 1 hit left?
		        JNE DRAW_NORMAL_DOUBLE              ; No (it has 2 left) -> Normal color
		        
				;  Damaged block - darker color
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
		    
		    MOV BL, 0Fh
		    JMP START_DRAWING
		    
	        DRAW_NORMAL:
		    ; Normal block - solid color
		    
	        START_DRAWING:
			   ; DRAWING LOOP: PIXEL BY PIXEL
		       MOV AH, 0Ch
		       MOV AL, BL
		       MOV BH, 00h
		       INT 10h
		    
		       INC CX
		       MOV AX, CX
		       SUB AX, CURRENT_X
		       CMP AX, BLOCK_WIDTH
		       JNG START_DRAWING
		       
			   ; Finish row, move to next row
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
		    
			; Load data from the current block 
	        NEXT_BLOCK_INIT:
		       MOV AX, BLOCKS[SI]          ; X (offset 0)
		       MOV CURRENT_X, AX
		       ADD SI, 2
		    
		       MOV AX, BLOCKS[SI]          ; Y (offset 2)
		       MOV CURRENT_Y, AX
		       ADD SI, 2
		       
		       MOV AX, BLOCKS[SI]          ; Color (offset 4)
		       MOV CURRENT_COLOR, AX
		       ADD SI, 2
		       
		       MOV AX, BLOCKS[SI]          ; Type  (offset 6)
		       MOV CURRENT_TYPE, AX
		       ADD SI, 2
		       
		       MOV AX, BLOCKS[SI]          ; Hits_remaining   (offset 8)
		       MOV CURRENT_HITS_REMAINING, AX
		       ADD SI, 2
		       
		       MOV AX, BLOCKS[SI]          ; Powerup_type   (offset 10)
		       MOV CURRENT_POWERUP, AX
		       ADD SI, 2
		       
		       MOV AX, BLOCKS[SI]          ; Active    (offset 12 )
		       MOV CURRENT_ACTIVE, AX
		       ADD SI, 2
		       
			   ; CHECK IF THE BLOCK IS ACTIVE
		       CMP CURRENT_ACTIVE, 0
		       JE SKIP_DRAW_BLOCK_INIT
		    
			   ; DRAW THE BLOCK
		       PUSH SI
		       PUSH BX
		       CALL DRAW_SINGLE_BLOCK
		       POP BX
		       POP SI
		    
	        SKIP_DRAW_BLOCK_INIT:
		       DEC BX                         ; Decrement block counter
		       CMP BX, 0                      ;Are there any blocks left to process?
		       JNE NEXT_BLOCK_INIT
		
		 RET
	    DRAW_ALL_BLOCKS_INIT ENDP
	    
		; Clear the ball from the previous position
	    ERASE_OLD_BALL PROC NEAR
	    	MOV CX, BALL_PREV_X
	    	MOV DX, BALL_PREV_Y
	    	MOV SI, BALL_SIZE
	    	
	        ERASE_BALL_HORIZONTAL:
	    	  MOV AH, 0Ch
	    	  MOV AL, 00h                   ;Black color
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
	    	
			; UPDATE PREVIOUS POSITION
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
		    
			; UPDATE PREVIOUS POSITION
		    MOV AX, PADDLE_X
		    MOV PADDLE_PREV_X, AX
		
		 RET
	    ERASE_OLD_PADDLE ENDP
	    
		;Delete a block completely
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
                
                ; Redraw overlapping blocks in that area
                CALL REDRAW_BLOCKS_IN_AREA
            
            RET
        ERASE_BLOCK_COMPLETELY ENDP
    
        REDRAW_BLOCKS_IN_AREA PROC NEAR
            PUSH SI
            PUSH BX
            PUSH CX
            PUSH DX
            
            MOV SI, 0
            MOV BX, NUM_BLOCKS
            
            CHECK_NEXT_BLOCK_REDRAW:
                CMP SI, 840
                JGE DONE_REDRAW_AREA
            
            ; Check if the block is active
            MOV AX, BLOCKS[SI+12]       
            CMP AX, 0
            JE SKIP_REDRAW_CHECK
            
            ; Get coordinates of the current Block
            MOV AX, BLOCKS[SI]          
            MOV CX, AX
            MOV AX, BLOCKS[SI+2]        
            MOV DX, AX
            
            ; CHECK OVERLAP IN X (LEFT)
            MOV AX, CX
            ADD AX, BLOCK_WIDTH
            CMP AX, BLOCK_TO_ERASE_X
            JL SKIP_REDRAW_CHECK        
            
			; CHECK OVERLAP IN X (RIGHT)
            MOV AX, BLOCK_TO_ERASE_X
            ADD AX, BLOCK_WIDTH
            CMP CX, AX
            JG SKIP_REDRAW_CHECK        
            
            ; CHECK OVERLAP IN Y (UP)
            MOV AX, DX
            ADD AX, BLOCK_HEIGHT
            CMP AX, BLOCK_TO_ERASE_Y
            JL SKIP_REDRAW_CHECK        
            
			; CHECK OVERLAP IN Y (BOTTOM) 
            MOV AX, BLOCK_TO_ERASE_Y
            ADD AX, BLOCK_HEIGHT
            CMP DX, AX
            JG SKIP_REDRAW_CHECK        
            
            ;THERE IS OVERLAP - REDRAW THIS BLOCK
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
                ADD SI, 14                  ; Advance to the next block
                DEC BX
                CMP BX, 0
                JNE CHECK_NEXT_BLOCK_REDRAW
                
            DONE_REDRAW_AREA:
                POP DX                     ; Restore records
                POP CX
                POP BX
                POP SI
                RET
        REDRAW_BLOCKS_IN_AREA ENDP
	    
		; Redraw damaged block with darker color
	    REDRAW_DAMAGED_BLOCK_PROC PROC NEAR
		    CMP REDRAW_DAMAGED_BLOCK, 0
		    JE SKIP_REDRAW
		    
			; ERASE OLD BLOCK (draw black rectangle)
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
		    CMP AX, BLOCK_WIDTH                    ; Reached block width?
		    JNG ERASE_DAMAGED_HORIZONTAL
		    
		    MOV CX, DAMAGED_BLOCK_X
		    INC DX
		    MOV AX, DX
		    SUB AX, DAMAGED_BLOCK_Y
		    CMP AX, BLOCK_HEIGHT                   ; Reached block height?
		    JNG ERASE_DAMAGED_HORIZONTAL
		    
			; REDRAW WITH DARKER COLOR
		    MOV CX, DAMAGED_BLOCK_X
		    MOV DX, DAMAGED_BLOCK_Y
		    MOV BX, DAMAGED_BLOCK_COLOR
		    
			; Make color darker by adding 8
		    ADD BL, 08h
		    CMP BL, 10h 						 ; Is color >= 16?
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
		    
		    MOV REDRAW_DAMAGED_BLOCK, 0          ; Reset flag
		    
	        SKIP_REDRAW:
		       RET
	    REDRAW_DAMAGED_BLOCK_PROC ENDP
	    
	    DRAW_BORDER PROC NEAR

		    ;DRAW TOP BORDER 
		    MOV DX,BORDER_Y
		    MOV CX,BORDER_X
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
		    
			;DRAW BOTTOM BORDER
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
		    
			;DRAW LEFT BORDER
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
		    
			;DRAW RIGHT BORDER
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
		        CMP AX,BALL_SIZE            ; Reached ball size?
		        JNG DRAW_BALL_HORIZONTAL
		        
		        MOV CX,BALL_X
		        INC DX
		        MOV AX,DX
		        SUB AX,BALL_Y
		        CMP AX,BALL_SIZE            ; Reached ball size?
		        JNG DRAW_BALL_HORIZONTAL
		    
		 RET
	    DRAW_BALL ENDP
	    
	    DRAW_PADDLE PROC NEAR
		    MOV CX,PADDLE_X
		    MOV DX,PADDLE_Y
    
		    DRAW_PADDLE_HORIZONTAL:
		        MOV AH,0Ch
		        MOV AL,03h       ; Color cyan
		        MOV BH,00h
		        INT 10h
		        
		        INC CX
		        MOV AX, CX
		        SUB AX, PADDLE_X
		        CMP AX, PADDLE_WIDTH         ; Reached paddle width?
		        JNG DRAW_PADDLE_HORIZONTAL
		    
		        MOV CX, PADDLE_X
		        INC DX
		        MOV AX, DX
		        SUB AX, PADDLE_Y
		        CMP AX, PADDLE_HEIGHT         ; Reached paddle height?
		        JNG DRAW_PADDLE_HORIZONTAL  
		  RET
	    DRAW_PADDLE ENDP
	    
	    MOVE_BALL PROC NEAR
		    ; MOVE BALL HORIZONTALLY
		    MOV AX,BALL_VELOCITY_X
		    ADD BALL_X,AX
		    
			;CHECK COLLISION WITH LEFT BORDER
		    MOV AX,BORDER_X
		    ADD AX,BORDER_BOUNDS
		    CMP BALL_X,AX
		    JL NEG_VELOCITY_X
		    
			;CHECK COLLISION WITH RIGHT BORDER 
		    MOV AX,BORDER_X
		    ADD AX,BORDER_WIDTH
		    SUB AX,BALL_SIZE
		    SUB AX,BORDER_BOUNDS
		    CMP BALL_X,AX
		    JG NEG_VELOCITY_X
		    
			;MOVE BALL VERTICALLY
		    MOV AX,BALL_VELOCITY_Y
		    ADD BALL_Y,AX
		    
			;CHECK COLLISION WITH TOP BORDER
		    MOV AX,BORDER_Y
		    ADD AX,BORDER_BOUNDS
		    CMP BALL_Y,AX
		    JL NEG_VELOCITY_Y
		    
			;CHECK COLLISION WITH BOTTOM (LOSE LIFE)
		    MOV AX,BORDER_Y
		    ADD AX,BORDER_HEIGHT
		    SUB AX,BALL_SIZE
		    SUB AX,BORDER_BOUNDS
		    CMP BALL_Y,AX
		    JG TAKES_LIVES_FROM_THE_PLAYER
		    
		    ;CHECK COLLISION WITH PADDLE
			;Check if ball's right edge overlaps paddle's left edge
		    MOV AX, BALL_X
		    ADD AX, BALL_SIZE
		    CMP AX, PADDLE_X
		    JNG CHECK_BLOCK_COLLISION
		    
		    ; Check if ball's left edge overlaps paddle's right edge
		    MOV AX, PADDLE_X
		    ADD AX, PADDLE_WIDTH
		    CMP BALL_X, AX
		    JNL CHECK_BLOCK_COLLISION
		    
		    ; Check if ball's bottom edge overlaps paddle's top edge
		    MOV AX, BALL_Y
		    ADD AX, BALL_SIZE
		    CMP AX, PADDLE_Y
		    JNG CHECK_BLOCK_COLLISION
		    
			; Check if ball's top edge overlaps paddle's bottom edge
		    MOV AX, PADDLE_Y
		    ADD AX, PADDLE_HEIGHT
		    CMP BALL_Y, AX
		    JNL CHECK_BLOCK_COLLISION
		    
		    CALL PLAY_PADDLE_SOUND
		    JMP NEG_VELOCITY_Y
		    

	        CHECK_BLOCK_COLLISION:
			; Check if ball hit any blocks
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
		    
			; RESET BALL TO CENTER
		    MOV AX,BALL_ORIGINAL_X
		    MOV BALL_X,AX
		    MOV AX,BALL_ORIGINAL_Y
		    MOV BALL_Y,AX
		    
		    
		    CALL DEACTIVATE_POWERUP
		    
			;CHECK IF GAME OVER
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
		    XOR AX, AX                           ; Clear AX
		    MOV AL, LIVES
		    
		    ADD AL,30h                           ; Convert to ASCII (add '0')
		    MOV (TEXT_PLAYER_LIVES),AL
	        
		    RET
	    UPDATE_TEXT_PLAYER_ONE_LIVE ENDP

        CHECK_COLLISION_WITH_BLOCKS PROC NEAR
            MOV SI, 0
            
            NEXT_BLOCK_CHECK:
                ; CHECK ARRAY BOUNDS 
                CMP SI, 840                          ; Reached end? 
                JGE EXIT_COLLISION_CHECK
                
                ; CHECK IF BLOCK IS ACTIVE
                MOV AX, BLOCKS[SI+12]
                CMP AX, 0
                JE CONTINUE_NEXT_BLOCK
                
                ; GET BLOCK COORDINATES
                MOV CX, BLOCKS[SI]                   ; CX = block X
                MOV DX, BLOCKS[SI+2]                 ; DX = block Y
                
                ; Check X axis collision (left side)
                MOV AX, BALL_X                       ; Ball left X
                ADD AX, BALL_SIZE                    ; Ball right X
                CMP AX, CX                           ; Ball right < block left?
                JLE CONTINUE_NEXT_BLOCK
                
                ; Check X axis collision (right side)
                MOV AX, CX                           ; Block left X
                ADD AX, BLOCK_WIDTH                  ; Block right X
                CMP BALL_X, AX                       ; Ball left > block right?
                JGE CONTINUE_NEXT_BLOCK
                
                ; Check Y axis collision (top side)
                MOV AX, BALL_Y                        ; Ball top Y
                ADD AX, BALL_SIZE                     ; Ball bottom Y
                CMP AX, DX                            ; Ball bottom < block top?
                JLE CONTINUE_NEXT_BLOCK
                
                ; Check Y axis collision (bottom side)
                MOV AX, DX                            ; Block top Y
                ADD AX, BLOCK_HEIGHT                  ; Block bottom Y
                CMP BALL_Y, AX                        ; Ball top > block bottom?
                JGE CONTINUE_NEXT_BLOCK
                
                CALL PROCESS_BLOCK_HIT
                JMP EXIT_COLLISION_CHECK
            
            CONTINUE_NEXT_BLOCK:
                ADD SI, 14
                JMP NEXT_BLOCK_CHECK
                
            EXIT_COLLISION_CHECK:
                RET
        CHECK_COLLISION_WITH_BLOCKS ENDP

        PROCESS_BLOCK_HIT PROC NEAR
            ; SAVE BLOCK POSITION FOR ERASING
            MOV BLOCK_TO_ERASE_X, CX
            MOV BLOCK_TO_ERASE_Y, DX
            
            ; GET BLOCK TYPE
            MOV AX, BLOCKS[SI+6]
            MOV CURRENT_TYPE, AX
            
            ; PLAY SOUND BASED ON BLOCK TYPE 
            PUSH SI
            MOV AL, BYTE PTR CURRENT_TYPE
            CALL PLAY_BLOCK_SOUND
            POP SI
            
            ; CHECK BLOCK TYPE
            CMP CURRENT_TYPE, BLOCK_POWERUP
            JE HIT_POWERUP
            
            ; NORMAL OR DOUBLE BLOCK - REDUCE HITS
            MOV AX, BLOCKS[SI+8]           ; Load Hits_Remaining (offset 8)
            DEC AX
            MOV BLOCKS[SI+8], AX
            
            CMP AX, 0                      ; Hits remaining = 0?
            JG HIT_DAMAGED
            
            ; BLOCK DESTROYED (0 hits remaining)
            MOV BLOCK_REMOVED, 1
            MOV WORD PTR BLOCKS[SI+12], 0
            
            ; CHECK IF BLOCK HAS POWER-UP
            MOV AX, BLOCKS[SI+10]
            CMP AX, POWERUP_NONE
            JE HIT_FINISH
            
			;ACTIVATE POWER-UP
            MOV POWERUP_ACTIVATED, 1
            MOV ACTIVATED_POWERUP_TYPE, AX
            PUSH SI
            CALL ACTIVATE_POWERUP
            POP SI
            JMP HIT_FINISH
            
            HIT_DAMAGED:
			    ;BLOCK IS DAMAGED BUT NOT DESTROYED
                MOV AX, BLOCKS[SI]
                MOV DAMAGED_BLOCK_X, AX
                MOV AX, BLOCKS[SI+2]
                MOV DAMAGED_BLOCK_Y, AX
                MOV AX, BLOCKS[SI+4]
                MOV DAMAGED_BLOCK_COLOR, AX
                MOV REDRAW_DAMAGED_BLOCK, 1
                JMP HIT_FINISH
                
            HIT_POWERUP:
			    ; POWER-UP BLOCK HIT (destroyed in 1 hit)
                MOV BLOCK_REMOVED, 1
                MOV WORD PTR BLOCKS[SI+12], 0
                
                MOV AX, BLOCKS[SI+10]
                MOV POWERUP_ACTIVATED, 1
                MOV ACTIVATED_POWERUP_TYPE, AX
                PUSH SI
                CALL ACTIVATE_POWERUP
                POP SI
                JMP HIT_FINISH
                
            HIT_FINISH:
                NEG BALL_VELOCITY_Y
                RET
        PROCESS_BLOCK_HIT ENDP
	    

	    ACTIVATE_POWERUP PROC NEAR
    		CALL PLAY_POWERUP_ACTIVATE_SOUND
    		
			;SET ACTIVE POWER-UP AND TIMER
    		MOV AX, ACTIVATED_POWERUP_TYPE
    		MOV ACTIVE_POWERUP, AL
    		MOV POWERUP_TIMER, 100
    		
			;DETERMINE WHICH POWER-UP WAS ACTIVATED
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


	    UPDATE_POWERUPS PROC NEAR
		    CMP ACTIVE_POWERUP, POWERUP_NONE            ; Is there an active power-up?
		    JE NO_POWERUP_ACTIVE
		    
			; DECREMENT TIMER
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
		    
			; CHECK WHICH POWER-UP TO DEACTIVATE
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
                
				;CHECK FOR 'A' KEY (MOVE LEFT) 
                CMP AL,41h
                JE MOVE_PADDLE_LEFT
                CMP AL,61h
                JE MOVE_PADDLE_LEFT
                
				;CHECK FOR 'D' KEY (MOVE RIGHT)
                CMP AL,44h
                JE MOVE_PADDLE_RIGHT
                CMP AL,64h
                JE MOVE_PADDLE_RIGHT
                JMP EXIT_MOVE_PADDLE
                
                
                MOVE_PADDLE_LEFT:
                    MOV AX,PADDLE_VELOCITY
                    SUB PADDLE_X,AX
                    
			    	;CHECK LEFT BOUNDARY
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
                    
			    	;CHECK RIGHT BOUNDARY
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
            
			;DISPLAY "GAME OVER" TITLE
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 08h
            MOV DL, 10h
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_GAME_OVER_TITLE
            INT 21h
            
			;DISPLAY "PRESS R TO PLAY AGAIN"
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 0Ah
            MOV DL, 0Ah
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_GAME_OVER_RESTART
            INT 21h
            

			;DISPLAY "PRESS M TO EXIT TO MAIN MENU"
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
            ; RESET LEVEL TO 1
            MOV CURRENT_LEVEL, 1
            MOV AL, '1'
            MOV TEXT_LEVEL_NUM, AL
            RET
            
        EXIT_GAME_OVER_MENU:
            RET
            
        RESTART_GAME:
			;CLEAR PREVIOUS TEXT FROM SCREEN 
            ; (Draw spaces over the text)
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
          
		    ;RESET TO LEVEL 1 
            MOV CURRENT_LEVEL, 1
            MOV AL, '1'
            MOV TEXT_LEVEL_NUM, AL
            
            CALL LOAD_LEVEL
            
			;RESET GAME STATE
            MOV GAME_ACTIVE, 01h
            MOV LIVES, 03h
            
			;RESET BALL POSITION
            MOV AX, BALL_ORIGINAL_X
            MOV BALL_X, AX
            MOV BALL_PREV_X, AX
            MOV AX, BALL_ORIGINAL_Y
            MOV BALL_Y, AX
            MOV BALL_PREV_Y, AX
            
			;RESET PADDLE POSITION 
            MOV PADDLE_X, 84h
            MOV PADDLE_PREV_X, 84h
            MOV PADDLE_WIDTH, 1Fh
            
			;RESET BALL VELOCITY
            MOV AX, BALL_ORIGINAL_VELOCITY_X
            MOV BALL_VELOCITY_X, AX
            MOV AX, BALL_ORIGINAL_VELOCITY_Y
            MOV BALL_VELOCITY_Y, AX
            
            MOV ACTIVE_POWERUP, POWERUP_NONE
            MOV POWERUP_TIMER, 0
            
			;RESET ALL BLOCKS TO ACTIVE STATE
            MOV SI, 0
            MOV CX, NUM_BLOCKS
            
        RESET_BLOCKS_LOOP:
		    ; Set hits_remaining based on block type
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
            MOV WORD PTR BLOCKS[SI+8], 1              ; Normal = 1 hit
            JMP SET_ACTIVE
            
        SET_DOUBLE_HITS:
            MOV WORD PTR BLOCKS[SI+8], 2              ; Double = 2 hits
            JMP SET_ACTIVE
            
        SET_POWERUP_HITS:
            MOV WORD PTR BLOCKS[SI+8], 1              ; Power-up = 1 hit
            
        SET_ACTIVE:
            MOV WORD PTR BLOCKS[SI+12], 1             ; Set Active = 1
            
            ADD SI, 14                                ; Next block
            LOOP RESET_BLOCKS_LOOP
            
			;REDRAW EVERYTHING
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
            
			;DISPLAY "MAIN MENU" TITLE 
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 04h
            MOV DL, 04h
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_MAIN_MENU_TITLE
            INT 21h
            
			;DISPLAY "PLAY - S KEY" 
            MOV AH, 02h
            MOV BH, 00h
            MOV DH, 06h
            MOV DL, 04h
            INT 10h
            
            MOV AH, 09h
            LEA DX, TEXT_MAIN_MENU_PLAY
            INT 21h
            
			;DISPLAY "EXIT GAME - E KEY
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

            MOV AH, 00h
            MOV AL,00h
            INT 10h
            
            MOV AH, 4Ch                        ; Function: Terminate program
            INT 21h
            
          RET
          
        START_GAME_FROM_MENU:
            
            MOV CURRENT_LEVEL, 1
            MOV AL, '1'
            MOV TEXT_LEVEL_NUM, AL
            
            CALL LOAD_LEVEL
            
            MOV CURRENT_SCENE, 01h
            MOV GAME_ACTIVE, 01h
            
			;RESET GAME STATE 
            MOV LIVES, 03h

			;RESET BALL
            MOV AX, BALL_ORIGINAL_X
            MOV BALL_X, AX
            MOV BALL_PREV_X, AX
            MOV AX, BALL_ORIGINAL_Y
            MOV BALL_Y, AX
            MOV BALL_PREV_Y, AX
            
			;RESET PADDLE
            MOV PADDLE_X, 84h
            MOV PADDLE_PREV_X, 84h
            MOV PADDLE_WIDTH, 1Fh
            
			;RESET VELOCITIES 
            MOV AX, BALL_ORIGINAL_VELOCITY_X
            MOV BALL_VELOCITY_X, AX
            MOV AX, BALL_ORIGINAL_VELOCITY_Y
            MOV BALL_VELOCITY_Y, AX
            
			;DEACTIVATE POWER-UPS
            MOV ACTIVE_POWERUP, POWERUP_NONE
            MOV POWERUP_TIMER, 0
            
			;ACTIVATE ALL BLOCKS
            MOV SI, 0
            MOV CX, NUM_BLOCKS
            
        ACTIVATE_BLOCKS_LOOP:
		    ; Set hits_remaining based on block type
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
            MOV WORD PTR BLOCKS[SI+8], 1          ; Normal = 1 hit
            JMP SET_ACTIVE2
            
        SET_DOUBLE_HITS2:
            MOV WORD PTR BLOCKS[SI+8], 2          ; Double = 2 hits
            JMP SET_ACTIVE2
            
        SET_POWERUP_HITS2:
            MOV WORD PTR BLOCKS[SI+8], 1          ; Power-up = 1 hit
            
        SET_ACTIVE2:
            MOV WORD PTR BLOCKS[SI+12], 1         ; Set Active = 1
            
            ADD SI, 14
            LOOP ACTIVATE_BLOCKS_LOOP
            
			; DRAW INITIAL GAME STATE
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
