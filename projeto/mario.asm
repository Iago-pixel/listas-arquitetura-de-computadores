.text
.globl gerarmario gerarmariofim mariodentrodocastelo

# põe mario na tela (move ele caso tenha se movido)
# usado: $s4, $s1, $s3, $s5, $t8, $s7, $t9, $t6, $t7
# $s1 - move o Mario
# $s4, $t8, $t9, $t7 - registrador livre para ser manipulado
# $s3 - valor atual do meta
# $s7 - contador
# $t6 - move a tela para direita
# $s5 - contador usado no pulo
gerarmario:
	sw $s3, 0($sp)		# salvando o $s3 reserva que não será alterado
	addi $sp, $sp, -4
	sw $t7, 0($sp)		# liberando registrador
	addi $sp, $sp, -4
	sw $s3, 0($sp)		# salvando o $s3 que será alterado
	
	# verificar morte
	addi $t9, $0, 7
	proxlinhaverificacaomorte:
		addi $s3, $s3, 3504
		lw $s4, 4($s3)
		addi $t7, $0, 0x010100
		slt $s4, $t7, $s4
		bne $s4, $0, gameover
		lw $s4, -16($s3)
		slt $s4, $t7, $s4
		bne $s4, $0, gameover
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhaverificacaomorte
	
	# verificar se está no ar
	lw $s3, 0($sp)
	addi $s3, $s3, 28032
	
	addi $t8, $0, 4
	lw $s4, 4($s3)
	beq $s4, $t8, pernasvaoandar
	lw $s4, 0($s3)
	beq $s4, $t8, pernasvaoandar
	lw $s4, -4($s3)
	beq $s4, $t8, pernasvaoandar
	lw $s4, -8($s3)
	beq $s4, $t8, pernasvaoandar
	lw $s4, -12($s3)
	beq $s4, $t8, pernasvaoandar
	lw $s4, -16($s3)
	beq $s4, $t8, pernasvaoandar
	
	# esta voando
	lw $s3, 0($sp)
	addi $s3, $s3, 21024
	addi $s4, $0, 0x010101
	sw $s4, 0($s3)
	sw $s4, -12($s3)
	addi $s4, $0, 0xd82800
	sw $s4, -4($s3)
	sw $s4, -8($s3)
	addi $s3, $s3, 3504
	sw $0, -4($s3)
	sw $0, -8($s3)
	
	j pernasvaovoar

	pernasvaoandar:
	# ajeitando bracos
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 10512
	sw $0, 0($s3)
	sw $0, -12($s3)
	addi $s3, $s3, 7008
	addi $s4, $0, 0xdeb79d
	sw $s4, 0($s3)
	sw $s4, -12($s3)
	
	# ajeitando pernas
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 21024
	sw $0, 0($s3)
	sw $0, -12($s3)
	addi $s3, $s3, 3504
	addi $s4, $0, 0x010101
	sw $s4, -4($s3)
	sw $s4, -8($s3)
	
	pernasvaovoar:
	# verificando teto
	lw $s3, 0($sp)		# recupera valor de $s3
	
	addi $t9, $0, 7
	addi $s3, $s3, -3504
	lw $s4, 0($s3)
	beq $s4, $t9, finalizarpulo
	lw $s4, -4($s3)
	beq $s4, $t9, finalizarpulo
	lw $s4, -8($s3)
	beq $s4, $t9, finalizarpulo
	lw $s4, -12($s3)
	beq $s4, $t9, finalizarpulo
	j verificarsepisoumob
	finalizarpulo:
	add $s5, $0, $0
	
	verificarsepisoumob:
	# verifica se pisou em algum mob
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 28032
	addi $s3, $s3, 4
	
	lw $s4, 0($s3)
	addi $t8, $0, 8
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	addi $s3, $s3, -4
	lw $s4, 0($s3)
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	addi $s3, $s3, -4
	lw $s4, 0($s3)
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	addi $s3, $s3, -4
	lw $s4, 0($s3)
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	addi $s3, $s3, -4
	lw $s4, 0($s3)
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	addi $s3, $s3, -4
	lw $s4, 0($s3)
	beq $s4, $t8, pisougumba
	addi $t8, $0, 5
	beq $s4, $t8, pisougumba
	addi $t8, $0, -5
	beq $s4, $t8, pisougumba
	addi $t8, $0, 2
	beq $s4, $t8, pisougumba
	addi $t8, $0, -2
	beq $s4, $t8, pisougumba
	addi $t8, $0, 1
	beq $s4, $t8, pisougumba
	
	j verificarmovtela
	
	pisougumba:
	addi $s4, $0, 9
	sw $s4, 0($s3)
	addi $s5, $s5, 10
	
	verificarmovtela:
	# verifica movimentacao da tela
	slt $s4, $t6, $s1
	beq $s4, $0, naomovtela
	addi $s4, $0, 2984
	beq $s4, $t6, naomovtela
	add $t6, $0, $s1
	
	naomovtela:
	# verifica se Mario se move horizontalmente
	addi $s4, $0, 'a'
	beq $s0, $s4, mariosemove
	addi $s4, $0, 'd'
	beq $s0, $s4, mariosemove
	j verificarpulo
	
	mariosemove:
	# verificar se está no ar
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 28032
	
	addi $t8, $0, 4
	lw $s4, 4($s3)
	beq $s4, $t8, pernasandam
	lw $s4, 0($s3)
	beq $s4, $t8, pernasandam
	lw $s4, -4($s3)
	beq $s4, $t8, pernasandam
	lw $s4, -8($s3)
	beq $s4, $t8, pernasandam
	lw $s4, -12($s3)
	beq $s4, $t8, pernasandam
	lw $s4, -16($s3)
	beq $s4, $t8, pernasandam
	
	j pernasestaopulando
	
	pernasandam:
	# pernas andam
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s4, $0, 8
	div $s1, $s4
	mfhi $s4
	beq $s4, $0, clarearpedireito
		addi $s3, $s3, 21024
		sw $0, 0($s3)
		sw $0, -12($s3)
		addi $s4, $0, 0x990000
		sw $s4, -8($s3)
		addi $s4, $0, 0xd82800
		sw $s4, -4($s3)
		addi $s3, $s3, 3504
		addi $s4, $0, 0x414141
		sw $s4, -8($s3)
		addi $s4, $0, 0x010101
		sw $s4, -4($s3)
		j verificarmovmario
		clarearpedireito:
		addi $s3, $s3, 21024
		sw $0, 0($s3)
		sw $0, -12($s3)
		addi $s4, $0, 0x990000
		sw $s4, -4($s3)
		addi $s4, $0, 0xd82800
		sw $s4, -8($s3)
		addi $s3, $s3, 3504
		addi $s4, $0, 0x414141
		sw $s4, -4($s3)
		addi $s4, $0, 0x010101
		sw $s4, -8($s3)
	j verificarmovmario
	
	pernasestaopulando:
	verificarmovmario:
	addi $s4, $0, 'a'
	beq $s0, $s4, mariomovesq
	addi $s4, $0, 'd'
	bne $s0, $s4, verificarpulo
	
	# move Mario para direita
	
	# verificando se coloca mao pra cima
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 21024
	lw $s4, 0($s3)
	addi $t9, $0, 0x010101
	bne $s4, $t9, verificasepodeandarfrente
	
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 10512
	addi $s4, $0, 0xdeb79d
	sw $s4, 0($s3)
	addi $s3, $s3, 7008
	sw $0, 0($s3)
	
	# verificar se pode andar para frente
	verificasepodeandarfrente:
	lw $s3, 0($sp)		# salvando o $s3 pois será alterado
	addi $t9, $0, 7
	proxlinhaverificacao:
		addi $s3, $s3, 3504
		lw $s4, 4($s3)
		addi $t8, $0, 7
		beq $t8, $s4, verificarpulo
		addi $t8, $0, 4
		beq $t8, $s4, verificarpulo
		addi $t8, $0, 3
		beq $t8, $s4, verificarpulo
		addi $t8, $0, 16
		beq $t8, $s4, terminoufase
		bne $s4, $0, gameover
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhaverificacao

	addi $s1, $s1, 4
	add $s0, $0, $0
	lw $s3, 0($sp)		# recupera valor de $s3
	
	# ajeitando chapeu
	addi $s3, $s3, 7008
	addi $s4, $0, 0xd82800
	sw $s4, 0($s3)
	sw $0, -12($s3)
	
	naoajeitachapeu:
	lw $s3, 0($sp)		# recupera valor de $s3

	addi $t9, $0, 8
	proxlinhamariodir:
		addi $t8, $0, 5
		proxcelmariodir:
			lw $s4, 0($s3)
			sw $s4, 4($s3)
			sw $0, 0($s3)
			addi $s3, $s3, -4
			addi $t8, $t8, -1
			bne $t8, $0, proxcelmariodir
			sw $0, 0($s3)
		addi $s3, $s3, 3524
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhamariodir
	
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 4
	sw $s3, 0($sp)		# salvando o $s3 pois foi alterado

	j verificarpulo
	
	# move Mario para esquerda
	mariomovesq:
	
	# verificando se coloca mao pra cima
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 21024
	lw $s4, 0($s3)
	addi $t9, $0, 0x010101
	bne $s4, $t9, verificasepodeandartras
	
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 10512
	addi $s4, $0, 0xdeb79d
	sw $s4, -12($s3)
	addi $s3, $s3, 7008
	sw $0, -12($s3)
	
	# verificar se pode andar para trás
	verificasepodeandartras:
	lw $s3, 0($sp)		# salvando o $s3 pois será alterado
	addi $t9, $0, 7
	proxlinhaverificacaotras:
		addi $s3, $s3, 3504
		lw $s4, -16($s3)
		addi $t8, $0, 7
		beq $t8, $s4, verificarpulo
		addi $t8, $0, 4
		beq $t8, $s4, verificarpulo
		addi $t8, $0, 3
		beq $t8, $s4, verificarpulo
		bne $s4, $0, gameover
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhaverificacaotras

	addi $s1, $s1, -4
	add $s0, $0, $0
	
	lw $s3, 0($sp)		# recupera valor de $s3

	# movendo para esquerda
	lw $s4, 0($s3)
	sw $s4, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	sw $0, -4($s3)
	
	addi $s3, $s3, 3504
	addi $s4, $s4, 0xd82800
	sw $s4, -16($s3)
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	sw $0, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -12($s3)
	sw $s4, -16($s3)
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	lw $s4, 0($s3)
	sw $s4, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -12($s3)
	sw $s4, -16($s3)
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	lw $s4, 0($s3)
	sw $s4, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -12($s3)
	sw $s4, -16($s3)
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	lw $s4, 0($s3)
	sw $s4, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -12($s3)
	sw $s4, -16($s3)
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	lw $s4, 0($s3)
	sw $s4, -4($s3)
	sw $0, 0($s3)
	
	addi $s3, $s3, 3504
	lw $s4, -8($s3)
	sw $s4, -12($s3)
	lw $s4, -4($s3)
	sw $s4, -8($s3)
	sw $0, -4($s3)

	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, -4
	sw $s3, 0($sp)		# salvando o $s3 pois foi alterado	
	
	verificarpulo:
	
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $t9, $0, 4		# 4 é piso
	addi $s3, $s3, 28032
	lw $t8, 4($s3)
	beq $t9, $t8, podepular
	lw $t8, 0($s3)
	beq $t9, $t8, podepular
	lw $t8, -4($s3)
	beq $t9, $t8, podepular
	lw $t8, -8($s3)
	beq $t9, $t8, podepular
	lw $t8, -12($s3)
	beq $t9, $t8, podepular
	lw $t8, -16($s3)
	beq $t9, $t8, podepular
		addi $t9, $0, 20
		beq $s5, $t9, naopodepular
	podepular:
	beq $s5, $0, gravidademario
		lw $s3, 0($sp)		# recupera valor de $s3
		
		addi $s4, $0, 0xd82800
		sw $s4, -8($s3)
		sw $s4, -4($s3)
		
		addi $t9, $0, 8
		proxlinhamariopulo:
			addi $t8, $0, 5
			proxcelmariopulo:
				lw $s4, 0($s3)
				sw $s4, -3504($s3)
				sw $0, 0($s3)
				addi $s3, $s3, -4
				addi $t8, $t8, -1
				bne $t8, $0, proxcelmariopulo
			addi $s3, $s3, 3524
			addi $t9, $t9, -1
			bne $t9, $0, proxlinhamariopulo
		addi $s5, $s5, -1
		j fimgerarmario
	naopodepular:
		add $s5, $0, $0
	gravidademario:
		lw $s3, 0($sp)		# recupera valor de $s3
		lw $t9, 0($s3)
		addi $t8, $0, -6
		beq $t9, $t8, por6
		sw $t8, 0($s3)
		
		addi $t9, $0, 4		# 4 é piso
		addi $s3, $s3, 28032
		lw $t8, 4($s3)
		beq $t9, $t8, estanochao
		lw $t8, 0($s3)
		beq $t9, $t8, estanochao
		lw $t8, -4($s3)
		beq $t9, $t8, estanochao
		lw $t8, -8($s3)
		beq $t9, $t8, estanochao
		lw $t8, -12($s3)
		beq $t9, $t8, estanochao
		lw $t8, -16($s3)
		beq $t9, $t8, estanochao
			lw $s3, 0($sp)		# recupera valor de $s3
			
			sw $0, -8($s3)
			sw $0, -4($s3)
			
			addi $s3, $s3, 24528
			addi $t9, $0, 8
			proxlinhamariograv:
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
				bne $t9, $0, proxlinhamariograv
		j fimgerarmario
	estanochao:
		add $s5, $0, $0
		j fimgerarmario
	por6:
		addi $t8, $0, 6
		sw $t8, 0($s3)
		j fimgerarmario
	terminoufase:
		lw $s3, 0($sp)
		addi $s4, $0, 17
		sw $s4, 0($s3)
	fimgerarmario:
		addi $sp, $sp, 4
		lw $t7, 0($sp)
		addi $sp, $sp, 4
		lw $s3, 0($sp)		# recupera valor de $s3
		jr $ra

# poe mario na tela e move ele para o castelo
# usado: $s4, $s3, $t8, $t9
# $s4, $t8, $t9 - registrador livre para ser manipulado
# $s3 - valor atual do meta
gerarmariofim:
	sw $s3, 0($sp)		# salvando o $s3 reserva que não será alterado
	addi $sp, $sp, -4
	sw $s3, 0($sp)		# salvando o $s3 reserva que será alterado
	
	addi $t8, $0, 18
	lw $s4, 4($s3)
	beq $t8, $s4, por19
	
	# verificar se está no ar
	addi $s3, $s3, 28032
	
	addi $t8, $0, 4
	lw $s4, 4($s3)
	beq $s4, $t8, andarparacastelo
	lw $s4, 0($s3)
	beq $s4, $t8, andarparacastelo
	lw $s4, -4($s3)
	beq $s4, $t8, andarparacastelo
	lw $s4, -8($s3)
	beq $s4, $t8, andarparacastelo
	lw $s4, -12($s3)
	beq $s4, $t8, andarparacastelo
	
	# cair
	lw $s3, 0($sp)		# recupera valor de $s3
	
	lw $s4, 0($s3)
	addi $t8, $0, -17
	beq $s4, $t8, por17
	sw $t8, 0($s3)
			
	sw $0, -8($s3)
	sw $0, -4($s3)
			
	addi $s3, $s3, 24528
	addi $t9, $0, 8
	proxlinhamariocaindo:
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
		bne $t9, $0, proxlinhamariocaindo
	j fimgerarmariofim
	
	andarparacastelo:
	lw $s3, 0($sp)		# recupera valor de $s3
	
	addi $t8, $0, 16
	addi $s3, $s3, -3504
	lw $t9, 0($s3)
	bne $t8, $t9, naotembastao
	
	subirnobastao:
		addi $s3, $s3, -3504
		lw $t9, 0($s3)
		beq $t8, $t9, subirnobastao
		addi $s3, $s3, -4
		lw $s4, 0($s3)
		addi $t8, $0, 20
		bne $s4, $t8, naotembastao
		addi $t8, $0, 21
		sw $t8, 0($s3)
		
	naotembastao:
	lw $s3, 0($sp)		# recupera valor de $s3
	
	lw $s4, 0($s3)
	addi $t8, $0, -17
	beq $s4, $t8, por17
	sw $t8, 0($s3)
	
	# ajeitando bracos
	addi $s3, $s3, 10512
	sw $0, 0($s3)
	sw $0, -12($s3)
	addi $s3, $s3, 7008
	addi $s4, $0, 0xdeb79d
	sw $s4, 0($s3)
	sw $s4, -12($s3)
	
	# ajeitando pernas
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 21024
	sw $0, 0($s3)
	sw $0, -12($s3)
	addi $s3, $s3, 3504
	addi $s4, $0, 0x010101
	sw $s4, -4($s3)
	sw $s4, -8($s3)
	
	# pernas andam
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s4, $0, 8
	div $s1, $s4
	mfhi $s4
	beq $s4, $0, clarearpedireitofim
		addi $s3, $s3, 21024
		sw $0, 0($s3)
		sw $0, -12($s3)
		addi $s4, $0, 0x990000
		sw $s4, -8($s3)
		addi $s4, $0, 0xd82800
		sw $s4, -4($s3)
		addi $s3, $s3, 3504
		addi $s4, $0, 0x414141
		sw $s4, -8($s3)
		addi $s4, $0, 0x010101
		sw $s4, -4($s3)
		j continuarparacastelo
		clarearpedireitofim:
		addi $s3, $s3, 21024
		sw $0, 0($s3)
		sw $0, -12($s3)
		addi $s4, $0, 0x990000
		sw $s4, -4($s3)
		addi $s4, $0, 0xd82800
		sw $s4, -8($s3)
		addi $s3, $s3, 3504
		addi $s4, $0, 0x414141
		sw $s4, -4($s3)
		addi $s4, $0, 0x010101
		sw $s4, -8($s3)
		
	continuarparacastelo:
	addi $s1, $s1, 4
	
	lw $s3, 0($sp)		# recupera valor de $s3

	addi $t9, $0, 8
	proxlinhamariodirfim:
		addi $t8, $0, 5
		proxcelmariodirfim:
			lw $s4, 0($s3)
			sw $s4, 4($s3)
			sw $0, 0($s3)
			addi $s3, $s3, -4
			addi $t8, $t8, -1
			bne $t8, $0, proxcelmariodirfim
			sw $0, 0($s3)
		addi $s3, $s3, 3524
		addi $t9, $t9, -1
		bne $t9, $0, proxlinhamariodirfim
	
	lw $s3, 0($sp)		# recupera valor de $s3
	addi $s3, $s3, 4
	sw $s3, 0($sp)		# salvando o $s3 pois foi alterado
	
	j fimgerarmariofim
	
	por17:
	addi $t8, $0, 17
	sw $t8, 0($s3)
	j fimgerarmariofim
	
	por19:
	addi $t8, $0, 19
	sw $t8, 0($s3)
	
	fimgerarmariofim:
		addi $sp, $sp, 4
		lw $s3, 0($sp)		# recupera valor de $s3
		jr $ra

# remove o Mario do jogo
# usado: $s3, $t8, $t9, $t1
# $t8, $t9 - registrador livre para ser manipulado
# $t1 - contador para vitoria
# $s3 - valor atual do meta
mariodentrodocastelo:
	sw $s3, 0($sp)		# salvando o $s3 reserva que não será alterado
	
	addi $t8, $0, 7
	proxlinhadelmario:
		addi $s3, $s3, 3504
		addi $t9, $0, 4
		
		sw $0, 0($s3)
		sw $0, -4($s3)
		sw $0, -8($s3)
		sw $0, -12($s3)

		addi $t8, $t8, -1
		bne $t8, $0, proxlinhadelmario
	
	addi $t1, $t1, -1
	
	lw $s3, 0($sp)		# recupera valor de $s3
	jr $ra
	
	