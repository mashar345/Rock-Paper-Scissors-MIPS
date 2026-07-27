.data
    welcome_msg: .asciiz "\n=== WELCOME TO ROCK, PAPER, SCISSORS GAME ===\n"
    target_msg:  .asciiz "First to 3 points wins the match!\n"
    prompt_user: .asciiz "\nYour choice: 1=Rock, 2=Paper, 3=Scissors: "
    user_chosen: .asciiz "You chose: "
    comp_chosen: .asciiz "Computer chose: "
    tie_msg:     .asciiz "--> Round TIE! No points awarded.\n"
    win_msg:     .asciiz "--> You WIN this round! (+1 Point)\n"
    lose_msg:    .asciiz "--> Computer WINS this round! (+1 Point)\n"
    invalid_msg: .asciiz "--> Invalid choice! Please enter 1, 2, or 3.\n"
    user_victory: .asciiz "\n!!! CONGRATULATIONS !!! You won the match!\n"
    comp_victory: .asciiz "\n=== GAME OVER === Computer won the match!\n"
    user_score_str: .asciiz "Your Score: "
    comp_score_str: .asciiz "Computer Score: "
    newline:        .asciiz "\n"
    rock_str:    .asciiz "Rock\n"
    paper_str:   .asciiz "Paper\n"
    sciss_str:   .asciiz "Scissors\n"

.text
.globl main

main:
    li $s0, 0          
    li $s1, 0          

    li $v0, 4
    la $a0, welcome_msg
    syscall
    la $a0, target_msg
    syscall

game_loop:
    li $v0, 4
    la $a0, prompt_user
    syscall

    li $v0, 5
    syscall
    move $t0, $v0      

    blt $t0, 1, invalid_input
    bgt $t0, 3, invalid_input

    li $v0, 42         
    li $a0, 0          
    li $a1, 3          
    syscall
    addi $t1, $a0, 1   

    li $v0, 4
    la $a0, user_chosen
    syscall
    move $a0, $t0
    jal print_choice_name

    li $v0, 4
    la $a0, comp_chosen
    syscall
    move $a0, $t1
    
    jal print_choice_name

    beq $t0, $t1, match_tie

    sub $t2, $t0, $t1  
    li $t3, 1
    beq $t2, $t3, user_wins
    li $t3, -2
    beq $t2, $t3, user_wins

comp_wins:
    li $v0, 4
    la $a0, lose_msg
    syscall
    addi $s1, $s1, 1   
    j print_current_scores

user_wins:
    li $v0, 4
    la $a0, win_msg
    syscall
    addi $s0, $s0, 1   
    j print_current_scores

match_tie:
    li $v0, 4
    la $a0, tie_msg
    syscall

print_current_scores:
    li $v0, 4
    la $a0, user_score_str
    syscall
    li $v0, 1
    move $a0, $s0
    syscall
    
    li $v0, 4
    la $a0, newline
    syscall
    la $a0, comp_score_str
    syscall
    li $v0, 1
    move $a0, $s1
    syscall
    
    li $v0, 4
    la $a0, newline
    syscall

    beq $s0, 3, user_match_win
    beq $s1, 3, comp_match_win
    j game_loop

invalid_input:
    li $v0, 4
    la $a0, invalid_msg
    syscall
    j game_loop

print_choice_name:
    li $v0, 4
    beq $a0, 1, p_rock
    beq $a0, 2, p_paper
    la $a0, sciss_str
    syscall
    jr $ra
p_rock:
    la $a0, rock_str
    syscall
    jr $ra
p_paper:
    la $a0, paper_str
    syscall
    jr $ra

user_match_win:
    li $v0, 4
    la $a0, user_victory
    syscall
    j end_game

comp_match_win:
    li $v0, 4
    la $a0, comp_victory
    syscall

end_game:
    li $v0, 10         
    syscall