.text
.globl gumbaparaesquerda gumbaparadireita gravidade matargumba removergumba
# move o inimigo para a esquerda
# usado: $s2, $s3, $s4, $s5, $s6, $s7, $t8, $t9
# $s2 - inicio da linha atual do meta
# $s3 - valor atual do meta
# $s4, $s5, $t8, $t9 - registrador livre para ser manipulado
# $s6 - variavel que envia a cor dentro do modulo
# $s7 - contador
gumbaparaesquerda:
	sw $s5, 0($sp)		# salvando o $s4 pois sera° alterado
	addi $sp, $sp, -4
	sw $s3, 0($sp)		# salvando o $s3 pois sera° alterado

	addi $s4, $0, 2
	lw $s5, -16($s3)
	beq $s4, $s5, alternarparadir	# encostou em outro gumba
	addi $s4, $0, -2
	beq $s4, $s5, alternarparadir	# encostou em outro gumba
	addi $s4, $0, 1
	beq $s4, $s5, alternarparadir	# encostou em outro gumba

	sub $s4, $s3, $s2	# $s4 distancia do inicio da linha
	addi $s3, $s2, 17520
	add $s3, $s3, $s4	# $s3 eh o endereco da ponta do pe direito
	lw $s6, -16($s3)
	addi $s4, $0, 3
	lw $s3, 0($sp)
	beq $s6, $s4, alternarparadir	# fix para encostar no cano
	
		addi $s4, $0, 8
		div $s7, $s4
		mfhi $s4
		bne $s4, $0, fimmovesq	# deixa o movimento mais lento

		addi $t9, $0, 6			# $t9 - numero de linhas do gumba
		proxlinhaesq:
			addi $s4, $0, 4			# ate onde vai em relacao ao $t8
			addi $t8, $0, -12		# $t8 - variavel de manipulacao de movimento
			movcelesq:
				add $s5, $s3, $t8
				lw $s6, 0($s5)
				sw $s6, -4($s5)
				addi $t8, $t8, 4
				bne $t8, $s4, movcelesq
				sw $0, 0($s5)		# preenchendo 0s a direita
				addi $t9, $t9, -1	# contador de linhas
				beq $t9, $0, fimmovesq
				sub $s4, $s3, $s2	# pegando distancia em relacao a inicio da linha
				addi $s3, $s2, 3504	# indo para proxima linha
				add $s3, $s3, $s4	# indo para celula mais a direita do gumba para reiniciar ciclo
				j proxlinhaesq
		alternarparadir:
		addi $s4, $0, 2
		sw $s4, 0($s3)
	fimmovesq:
	lw $s3, 0($sp)
	addi $sp, $sp, 4
	lw $s5, 0($sp)
	jr $ra

# move o inimigo para a direita
# usado: $s2, $s3, $s4, $s5, $s6, $s7, $t8, $t9
# $s2 - inicio da linha atual do meta
# $s3 - valor atual do meta
# $s4, $s5, $t8, $t9 - registrador livre para ser manipulado
# $s6 - variavel que envia a cor dentro do modulo
# $s7 - contador
gumbaparadireita:
	sw $s5, 0($sp)
	addi $sp, $sp, -4
	sw $s3, 0($sp)
	
	addi $s4, $0, 1
	lw $s5, 16($s3)
	beq $s4, $s5, alternarparaesq	# encostou em outro gumba
	addi $s4, $0, 2
	beq $s4, $s5, alternarparaesq	# encostou em outro gumba
	addi $s4, $0, -2
	beq $s4, $s5, alternarparaesq	# encostou em outro gumba
	
	sub $s4, $s3, $s2	# $s4 distancia do inicio da linha
	addi $s3, $s2, 17520	# indo pro inicio da linha aonde esta o pe do gumba
	add $s3, $s3, $s4	# $s3 eh o endereco da ponta do pe direito
	lw $s6, 4($s3)
	addi $s4, $0, 3
	lw $s3, 0($sp)		# recupera valor de $s3
	beq $s6, $s4, alternarparaesq	# encostou em algo
	
		addi $s4, $0, 8
		div $s7, $s4
		mfhi $s4
		bne $s4, $0, fimmovdir	# deixa o movimento mais lento

		addi $s4, $0, -2
		lw $s5, 0($s3)
		beq $s5, $s4, por2
		
		addi $t9, $0, 6		# $t9 - n√∫mero de linhas do gumba
		addi $s4, $0, -2
		sw $s4, 0($s3)		# fix - parar de se mover para direita sem parar
		proxlinhadir:
			addi $s4, $0, -16	# ate onde vai em relacao ao $t8
			addi $t8, $0, 0		# $t8 - variavel de manipulacao de movimento
			movceldir:
				add $s5, $s3, $t8
				lw $s6, 0($s5)
				sw $s6, 4($s5)
				addi $t8, $t8, -4
				bne $t8, $s4, movceldir
				sw $0, 0($s5)	# preenchendo 0s a esquerda
			addi $t9, $t9, -1	# contador de linhas
			beq $t9, $0, fimmovdir
			sub $s4, $s3, $s2	# pegando distancia em relacao a inicio da linha
			addi $s3, $s2, 3504	# indo para proxima linha
			add $s3, $s3, $s4	# indo para celula mais a direita do gumba para reiniciar ciclo
			j proxlinhadir
		por2:
		addi $s4, $0, 2
		sw $s4, 0($s3)
		j fimmovdir
		alternarparaesq:
		addi $s4, $0, 1
		sw $s4, 0($s3)
	fimmovdir:
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $sp, $sp, 4
	lw $s5, 0($sp)
	jr $ra

# usado: $s3, $s4, $s2, $s6, $s5, $t8, $t9, $s7
# $s3 - valor atual do meta
# $s2 - inicio da linha atual do meta
# $s4, $s5, $t8, $t9  - registrador livre para ser manipulado
# $s6 - variavel que envia a cor dentro do modulo
# $s7 - contador
gravidade:
	sw $s5, 0($sp)
	addi $sp, $sp, -4
	sw $s3, 0($sp)		# salvando o $s3 pois sere alterado
	
	# fix - parar de cair mmuito rapido
	addi $s4, $0, -5
	lw $s5, 0($s3)
	beq $s4, $s5, por5
	addi $s4, $0, -5
	sw $s4, 0($s3)

	addi $s3, $s3, 21028	# embaixo do pe direito
	lw $s6, 0($s3)
	addi $s4, $0, 4
	beq $s6, $s4, fimgrav	# ta no chao
	
	addi $t9, $0, 7
	proxlinhagrav:
		addi $s4, $0, -16		# at√© onde vai em relacao ao $t8
		addi $t8, $0, 0			# $t8 - variavel de manipulacao de movimento
			movcelgrav:
				add $s5, $s3, $t8
				lw $s6, -3504($s5)
				sw $s6, 0($s5)
				addi $t8, $t8, -4
				bne $t8, $s4, movcelgrav
		addi $s3, $s3, -3504
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhagrav
		j fimgrav
	por5:
	addi $s4, $0, 5
	sw $s4, 0($s3)
	fimgrav:
	lw $s3, 0($sp)
	addi $sp, $sp, 4
	lw $s5, 0($sp)
	jr $ra

# usado: $s3, $s4, $t8, $t9
# $s3 - valor atual do meta
# $s4, $t8, $t9  - registrador livre para ser manipulado
matargumba:
	sw $s3, 0($sp)		# salvando o $s3 pois sere alterado
	
	detectarreferencia:
	lw $s4, -4($s3)
	addi $t8, $0, 5
	beq $s4, $t8, esmagargumba
	addi $t8, $0, -5
	beq $s4, $t8, esmagargumba
	lw $s4, 4($s3)
	addi $t8, $0, 1
	beq $s4, $t8, incrementarreferencia
	addi $t8, $0, 2
	beq $s4, $t8, incrementarreferencia
	addi $t8, $0, -2
	beq $s4, $t8, incrementarreferencia
	addi $s3, $s3, 4
	j detectarreferencia
	
	incrementarreferencia:
	addi $s3, $s3, 4
	
	esmagargumba:
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	addi $s3, $s3, 3504
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	addi $s3, $s3, 3504
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	addi $s3, $s3, 3504
	addi $t8, $0, 15
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $t8, 0($s3)
	addi $s3, $s3, 3504
	addi $t8, $0, 0x9b5c27
	sw $t8, -12($s3)
	sw $t8, -8($s3)
	sw $t8, -4($s3)
	sw $t8, 0($s3)
	
	lw $s3, 0($sp)
	jr $ra

# usado: $s3, $t8
# $s3 - valor atual do meta
# $t8, $t9  - registrador livre para ser manipulado
removergumba:
	sw $s3, 0($sp)		# salvando o $s3 pois sere alterado
	
	lw $t9, 0($s3)
	addi $t8, $0, 10
	bne $t9, $t8, contremovergumba
	
	sw $0, 0($s3)
	addi $s3, $s3, 3504
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	addi $s3, $s3, 3504
	sw $0, -12($s3)
	sw $0, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	j fimremovergumba
	
	contremovergumba:
	addi $t9, $t9, -1
	sw $t9, 0($s3)
	
	fimremovergumba:
	lw $s3, 0($sp)
	jr $ra