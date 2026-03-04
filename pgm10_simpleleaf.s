#actual start of the main program
#implements a leaf example
#   int leaf_example (int g, int h, int i, int j)
#   {
#       int f;
#       f = (g + h) - (i + j);
#       return f;
#   }
#assumes:
#  f is in $s0 an d g, h, i and j are in registers $a0 through $a3


	.globl main
main:				#main has to be a global label
	addu	$s7, $0, $ra	#save the return address in a global register
	
	#initialize $s0 to -1
	li $s0, -1
        #g = 5, 
	li $a0, 5
        #h = -20
	li $a1, -20
        #i = 13
	li $a2, 13
        #j = 3
	li $a3, 3
	#call the function leaf_example
	jal leaf_example
	#set f to the computed value
	move $s0, $v0
		#print out f
        .data
        .globl  message
message:        .asciiz "\nThe value of f is: " #string to print
        .text
        li      $v0, 4          #print_str (system call 4)
        la      $a0, message    # takes the address of string as an argument
        syscall

        li      $v0, 1          #print_int (system call 1)
        add     $a0, $0, $s0    #put value to print in $a0
        syscall

                       
        addu    $ra, $0, $s7    #restore the return address
        jr      $ra             #return to the main program
        add     $0, $0, $0      #nop

	.globl  leaf_example
leaf_example:
	#make space on the stack for three items
	addi $sp, $sp, -12
	#save register $t1
	sw $t1, 0($sp)
	#save register $t2
	sw $t2, 4($sp)
	#save register $s0
	sw $s0, 8($sp)
        #register $t0 contains g + h
	add $t0, $a0, $a1
        #register $t1 contains i + j
	add $t1, $a2, $a3
        #f = (g + h) - (i + j)
	sub $v0, $t0, $t1
	#returns f, hint, use "$v0"
	#restore register $s0
	lw $s0, 8($sp)
	#restore register $t0 
	lw $t2, 4($sp)
	#restore register $t1
	lw $t1, 0($sp)
	#adjust the stack before the return
	addi $sp, $sp, 12 
	#return to the calling program
	jr $ra



