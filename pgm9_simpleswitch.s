#actual start of the main program
#implements the switch example 
#   switch (k) {
#       case 0:  f = i + j; break;
#       case 1:  f = g + h; break;
#       case 2:  f = g - h; break;
#       case 3:  f = i - j; break;
#       default: break;
#   }
#assumes:
#  variables f through  j are in registers $s0 through $s5 
#  $t2 has 4 and $t4 has JumpTable

	.globl main
main:				#main has to be a global label
	addu	$s7, $0, $ra	#save the return address in a global register

                       #Initialize variables
	add	$s0, $0, $0	#f = 0
        addi    $s1, $0, 5      #g = 5
        addi    $s2, $0, -20    #h = -20
        addi    $s3, $0, 13     #i = 13
        addi    $s4, $0, 3      #j = 3
	addi	$s5, $0, 2	#k = 2 (but try changing this)
        addi    $t2, $0, 4      #register $t2 has 4
        la      $t4, JumpTable  #register $t4 has JumpTable


		# Handle k not in [0, 3] first
	#if (k < 0)
	slt $t3, $s5, $zero
	#    go to Exit
	bne $t3, $zero, EndSwitch
	slt $t3, $s5, $t2
	#    go to Exit
	beq $t3, $zero, EndSwitch

       		# switch (k) performed by using a table of jump addresses 
	# 4*k and store it in $t1
	mul $t1, $s5, $t2
	#put address of JumpTable[k] in $t1
	add $t1, $t1, $t4
	#$t0 has value of JumpTable[k]
	lw $t0, 0($t1)
	#Execute switch based on index k
	jr $t0


	#case 0: f = i + j
	#break
L0:
	add $s0, $s0, $s4
	j EndSwitch
	#case 1: f = g + h
	#break
L1:
	add $s0, $s1, $s2
	j EndSwitch
	#case 2: f = g - h
	#break
L2:
	sub $s0, $s1, $s2
	j EndSwitch
	#case 3: f = i - j
	#end of switch
L3:
	sub $s0, $s0, $s4
	j EndSwitch
EndSwitch:

	.data
JumpTable:	.word	L0, L1, L2, L3

                        #Output the value of f to see how far we got 
        .globl  message1
message1:       .asciiz "\nThe value of f is: " #string to print
        .text
        li      $v0, 4          #print_str (system call 4)
        la      $a0, message1   # takes the address of string as an argument
        syscall
        li      $v0, 1          #print_int (system call 1)
        add     $a0, $0, $s0    #put value f in $a0 for printing
        syscall
	
                       #Usual stuff at the end of the main
	addu	$ra, $0, $s7	#restore the return address
	jr	$ra		#return to the main program
	add	$0, $0, $0	#nop

