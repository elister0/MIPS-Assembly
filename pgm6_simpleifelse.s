#actual start of the main program
#to perform the calculation
#      if (i == j)
#          f = g + h;
#      else f = g - h;
#
#assumes:
#  variables f through j are in registers $s0 through $s4


	.globl main
main:				#main has to be a global label
	addu	$s7, $0, $ra	#save the return address in a global register
	
                       #Initialize variables   
	#f = 6
	addi $s0, $zero, 6
        #g = 5
	addi $s1, $zero, 5
        #h = -20
	addi $s2, $zero, -20
	#i = 13
	addi $s3, $zero, 13
	#j = 3
	addi $s4, $zero, 3

			#Example when condition i==j is false:
	#if (i != j) go to Else; hint, use "bne" and a symbolic address Else
	bne $s3, $s4, Else
	#f = g + h (skipped if i == j)
	add $s0, $s1, $s2
	#go to DoneIf, hint, use "j" and "DoneIf"
	j DoneIf
	#Else: f = g - h
	Else:
		sub $s0, $s1, $s2
	#DoneIf:	
	DoneIf:


                       #Output the value of f
	.data
	.globl	message	
message:	.asciiz "\nThe value of f is: "	#string to print
	.text
	li	$v0, 4		#print_str (system call 4)
	la	$a0, message 	# takes the address of string as an argument 
	syscall	

        li	$v0, 1		#print_int (system call 1)
        add	$a0, $0, $s0	#put value to print in $a0
        syscall

                       #Usual stuff at the end of the main
	addu	$ra, $0, $s7	#restore the return address
	jr	$ra		#return to the main program
	add	$0, $0, $0	#nop
