.text
.globl bandeira

bandeira:
	sw $s3, 0($sp)		# salvando o $s3 reserva que não será alterado
	
	# verificar se está no ar
	addi $s3, $s3, 28032
	
	addi $t8, $0, 4
	lw $s4, 0($s3)
	beq $s4, $t8, fimbandeira
	
	# cair
	lw $s3, 0($sp)		# recupera valor de $s3
	
	lw $s4, 0($s3)
	addi $t8, $0, -21
	beq $s4, $t8, por21
	sw $t8, 0($s3)
	
	addi $s3, $s3, 14016
	addi $t9, $0, 5
	proxlinhabandeiracaindo:
		lw $s4, 0($s3)
		sw $s4, 3504($s3)
		sw $0, 0($s3)
		lw $s4, -4($s3)
		sw $s4, 3500($s3)
		sw $0, -4($s3)
		lw $s4, -8($s3)
		sw $s4, 3496($s3)
		sw $0, -8($s3)
		lw $s4, -12($s3)
		sw $s4, 3492($s3)
		sw $0, -12($s3)
		addi $s3, $s3, -3504
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhabandeiracaindo
	j fimbandeira
		
	por21:
	addi $t8, $0, 21
	sw $t8, 0($s3)
	
	fimbandeira:
	lw $s3, 0($sp)		# recupera valor de $s3
	jr $ra
	