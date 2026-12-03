.text
.globl main fim

main:	lui $t7, 0xffff		# $t7 - verificar input teclado
	add $s7, $0, $0		# $s7 - contador
	aguardarenter:
	# GERAR TELA INICIAL
	lui $t0, 0x1001		# $t0 - valor da UG atual
	addi $t3, $t0, 0x8000	# $t3 - celula atual do menu
	
	addi $t4, $0, 2560
	geradortelainicialsuperior:
		lw $t5, 0($t3)
		sw $t5, 0($t0)
		addi $t0, $t0, 4
		addi $t3, $t3, 4
		addi $t4, $t4, -1
		bne $t4, $0, geradortelainicialsuperior
		
	addi $t4, $0, 3072
	addi $t5, $0, 30
	addi $t2, $0, 15
	div $s7, $t5
	mfhi $t5
	slt $t5, $t5, $t2
	bne $t5, $0, deixarpreto
	geradortelainicialmeio:
		lw $t5, 0($t3)
		sw $t5, 0($t0)
		addi $t0, $t0, 4
		addi $t3, $t3, 4
		addi $t4, $t4, -1
		bne $t4, $0, geradortelainicialmeio
	j verificarenter
	deixarpreto:
		sw $0, 0($t0)
		addi $t0, $t0, 4
		addi $t3, $t3, 4
		addi $t4, $t4, -1
		bne $t4, $0, deixarpreto
	
	addi $t4, $0, 2560
	geradortelainicialinferior:
		lw $t5, 0($t3)
		sw $t5, 0($t0)
		addi $t0, $t0, 4
		addi $t3, $t3, 4
		addi $t4, $t4, -1
		bne $t4, $0, geradortelainicialinferior
	
	verificarenter:
	addi $s7, $s7, 1
	lw $s0, 0($t7)
	beq $s0, $0, aguardarenter
	lw $s0, 4($t7)
      	addi $s4, $0, '\n'
      	bne $s0, $s4, aguardarenter
      	
	add $t6, $0, $0		# $t6 - move para direita a fase
	add $s1, $0, $0		# $s1 - move o Mario
	add $s5, $0, $0		# $s5 - contador usado no pulo
	looptela:
	lui $t0, 0x1001				# $t0 - valor da UG atual
	addi $t1, $0, 0x10020000		# $t1 - comeco do cenario
	addi $s2, $0, 0x10056C00		# $s2 - comeco do meta
	add $t2, $t6, $t1			# $t2 - valor do dado grafico atual
	add $s3, $t6, $s2			# $s3 - valor atual do meta
	addi $t3, $0, 64			# $t3 - contador de linhas
	gerartela:
		addi $t4, $0, 128	# $t4 - contador de UG
		gerarlinha:
			lw $t5, 0($s3)	# $t5 - variavel que envia a cor
			bne $t5, $0, verificarmonstros
			lw $s4, 0($t0)
			lw $t8, 0($t2)
			beq $s4, $t8, naoprecisadesenhar
			verificarmonstros:
			addi $s4, $0, 3
			beq $t5, $s4, naotemmosntro
			addi $s4, $0, 4
			beq $t5, $s4, naotemmosntro
			addi $s4, $0, 7
			beq $t5, $s4, naotemmosntro
			addi $s4, $0, 8
			beq $t5, $s4, naotemmosntro
			bne $t5, $0, temmonstro
				lw $t5, 0($t2)
				j desenharcelula
				naotemmosntro:
				lw $t5, 0($s3)
				j desenharcelula
				temmonstro:
				addi $s4, $0, 0x010100
				slt $s4, $s4, $t5
				bne $s4, $0, desenharcelula
					addi $s4, $0, 1
					beq $t5, $s4, rodargumbaparaesquerda
					addi $s4, $0, -2
					beq $t5, $s4, rodargumbaparadireita
					addi $s4, $0, 2
					beq $t5, $s4, rodargumbaparadireita
					addi $s4, $0, 5
					beq $t5, $s4, rodargravidade
					addi $s4, $0, -5
					beq $t5, $s4, rodargravidade
					addi $s4, $0, 6
					beq $t5, $s4, rodargerarmario
					addi $s4, $0, -6
					beq $t5, $s4, rodargerarmario
					addi $s4, $0, 9
					beq $t5, $s4, rodarmortegumba
					addi $s4, $0, 16
					slt $s4, $t5, $s4
					bne $s4, $0, rodarremovergumba	# essa deve ser sempre a ultima condicao
						rodargumbaparaesquerda:
						jal gumbaparaesquerda
						lw $t5, 0($s3)
						j desenharcelula
						rodargumbaparadireita:
						jal gumbaparadireita
						lw $t5, 0($s3)
						j desenharcelula
						rodargravidade:
						lw $t5, 0($s3)
						jal gravidade
						j desenharcelula
						rodargerarmario:
						lw $t5, 0($s3)
						jal gerarmario
						j desenharcelula
						rodarmortegumba:
						lw $t5, 0($s3)
						jal matargumba
						j desenharcelula
						rodarremovergumba:
						lw $t5, 0($s3)
						jal removergumba
			desenharcelula:
			sw $t5, 0($t0)
			naoprecisadesenhar:
			addi $t0, $t0, 4
			addi $t2, $t2, 4
			addi $s3, $s3, 4
			addi $t4, $t4, -1
			bne $t4, $0, gerarlinha
		addi $t1, $t1, 3504
		add $t2, $t6, $t1
		addi $s2, $s2, 3504
		add $s3, $t6, $s2
		addi $t3, $t3, -1
		bne $t3, $0, gerartela
	lw $s0, 0($t7)
	beq $s0, $0, ficarparado
	lw $s0, 4($t7)
      	addi $s4, $0, ' '
      	bne $s0, $s4, naopulou
      		bne $s5, $0, naopulou
      			addi $s5, $0, 20
      	naopulou:
	beq $t6, 2988, fim
	ficarparado:
	addi $s7, $s7, 1
	j looptela
	fim:
	lui $t0, 0x1001			# $t0 - valor da UG atual
	addi $t3, $0, 0x1008D800	# $t3 - celula atual da tela game over
	addi $t4, $0, 8192
	geradortelagameover:
		lw $t5, 0($t3)
		sw $t5, 0($t0)
		addi $t0, $t0, 4
		addi $t3, $t3, 4
		addi $t4, $t4, -1
		bne $t4, $0, geradortelagameover
	addi $v0, $0, 10
	syscall
