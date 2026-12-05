# 0 -> nada
# 1 -> movimenta o gumba para a esquerda
# 2 -> movimenta o gumba para a direita
# 3 -> paredes
# 4 -> piso
# 5 -> gravidade
# 6 -> referencia para localizar Mario
# 7 -> teto
# 8 -> tem gumba
# 9 -> mata gumba
# De 10 a 15 -> remover gumba
# 16 -> termina o jogo
# 17 -> versão do Mario que vai para o fim
# 18 -> apagar Mario
# 19 -> Mario entra no castelo
# 20 -> bandeira parada
# 21 -> bandeira caindo

def col_de_numero(coluna, linha_inferior, tamanho, numero):
    for i in range(tamanho):
        data[linha_inferior - i - 1][coluna - 1] = numero

def numero_em_celular(linha, coluna, numero):
    data[linha - 1][coluna - 1] = numero

def preencher_linha(linha, coluna_inicial, tamanho, cor):
    for i in range(tamanho):
        data[linha - 1][coluna_inicial - 1 + i] = cor

def piso(linha, coluna_inicial, tamanho):
    preencher_linha(linha, coluna_inicial, tamanho, 4)

def teto(linha, coluna_inicial, tamanho):
    preencher_linha(linha, coluna_inicial, tamanho, 7)

def parede(coluna, linha_inferior, tamanho):
    col_de_numero(coluna, linha_inferior, tamanho, 3)

def gerar_gumba(coluna_inicial, linha_inferior):
    preto = "0x010101"
    marrom_claro = "0xf5c2b9"
    marrom_escuro = "0x9b5c27"

    preencher_linha(linha_inferior, coluna_inicial, 4, preto)
    preencher_linha(linha_inferior - 1, coluna_inicial + 1, 2, marrom_claro)
    preencher_linha(linha_inferior - 2, coluna_inicial, 4, marrom_escuro)
    preencher_linha(linha_inferior - 3, coluna_inicial, 4, marrom_escuro)
    preencher_linha(linha_inferior - 4, coluna_inicial + 1, 2, marrom_escuro)

    preencher_linha(linha_inferior - 5, coluna_inicial, 2, 8)
    preencher_linha(linha_inferior - 5, coluna_inicial + 3, 1, 1)
    preencher_linha(linha_inferior - 5, coluna_inicial + 2, 1, 5)

def cano(linha_sup, coluna_esq):
    parede(coluna_esq, linha_sup + 3, 4)
    parede(coluna_esq + 8, linha_sup + 3, 4)

    linha_atual = linha_sup + 4
    while linha_atual < 56:
        numero_em_celular(linha_atual, coluna_esq + 1, 3)
        numero_em_celular(linha_atual, coluna_esq + 7, 3)
        linha_atual += 1

    piso(linha_sup, coluna_esq, 8)
    teto(linha_sup + 3, coluna_esq, 1)
    teto(linha_sup + 3, coluna_esq + 8, 1)

def cubo(linha_sup, coluna_esq, qtd=1):
    piso(linha_sup, coluna_esq, 5*qtd)
    teto(linha_sup + 3, coluna_esq, 5*qtd)

def escada(coluna_inicial, degrais, invertida=False, final_duplicado=False):
    linha = 52
    coluna = coluna_inicial
    qtd = degrais
    if final_duplicado:
        qtd += 1
    for _ in range(degrais):
        cubo(linha, coluna, qtd)
        linha -= 4
        if not invertida:
            coluna += 5
        qtd -= 1

def bandeira(linha_inferior, coluna_inicial):
    for i in range(38):
        preencher_linha(linha_inferior - 42 + i, coluna_inicial + 2, 1, 16)
    for i in range(4):
        preencher_linha(linha_inferior - 42 + i, coluna_inicial - 2 + i, 4 - i, "0xffffff")
    numero_em_celular(linha_inferior - 43, coluna_inicial + 1, 20)

def castelo(linha_inferior, coluna_inicial):
    preencher_linha(linha_inferior - 7, coluna_inicial + 8, 1, 18)

def gerar_mario(coluna_inicial, linha_inferior):
    vermelho = "0xd82800"
    # vermelho_claro = "0xee0000"
    pele = "0xdeb79d"
    roupa = "0x887000"
    bota = "0x010101"
    # bota_clara = "0x414141"

    preencher_linha(linha_inferior, coluna_inicial + 1, 1, bota)
    preencher_linha(linha_inferior, coluna_inicial + 2, 1, bota)
    preencher_linha(linha_inferior - 1, coluna_inicial + 1, 1, vermelho)
    preencher_linha(linha_inferior - 1, coluna_inicial + 2, 1, vermelho)

    preencher_linha(linha_inferior - 2, coluna_inicial, 1, pele)
    preencher_linha(linha_inferior - 2, coluna_inicial + 1, 2, vermelho)
    preencher_linha(linha_inferior - 2, coluna_inicial + 3, 1, pele)

    preencher_linha(linha_inferior - 3, coluna_inicial, 1, roupa)
    preencher_linha(linha_inferior - 3, coluna_inicial + 1, 2, vermelho)
    preencher_linha(linha_inferior - 3, coluna_inicial + 3, 1, roupa)

    preencher_linha(linha_inferior - 4, coluna_inicial + 1, 2, pele)
    preencher_linha(linha_inferior - 5, coluna_inicial + 1, 3, vermelho)
    preencher_linha(linha_inferior - 6, coluna_inicial + 1, 2, vermelho)
    preencher_linha(linha_inferior - 7, coluna_inicial + 3, 1, 6)

data = [[0 for _ in range(876)] for _ in range(64)]

gerar_mario(55, 55)

gerar_gumba(94, 55)
gerar_gumba(171, 55)
gerar_gumba(216, 55)
gerar_gumba(222, 55)
gerar_gumba(338, 21)
gerar_gumba(346, 21)
gerar_gumba(410, 55)
gerar_gumba(416, 55)
gerar_gumba(481, 55)
gerar_gumba(487, 55)
gerar_gumba(523, 55)
gerar_gumba(530, 55)
gerar_gumba(540, 55)
gerar_gumba(546, 55)
gerar_gumba(734, 55)
gerar_gumba(740, 55)

cano(48, 119)
cano(44, 161)
cano(40, 195)
cano(40, 241)
cano(48, 688)
cano(48, 755)

piso(56, 1, 291)
piso(56, 300, 63)
piso(56, 376, 269)
piso(56, 654, 222)

teto(1, 1, 875)

cubo(39, 68)
cubo(39, 85)
cubo(39, 90)
cubo(39, 95)
cubo(39, 100)
cubo(39, 105)
cubo(22, 95)
cubo(35, 271)
cubo(39, 325)
cubo(39, 330)
cubo(39, 335)
cubo(22, 340, 6)
cubo(22, 384, 3)
cubo(22, 399)
cubo(39, 399)
cubo(39, 422, 2)
cubo(39, 447)
cubo(39, 460)
cubo(22, 460)
cubo(39, 473)
cubo(39, 498)
cubo(22, 511, 3)
cubo(22, 540)
cubo(22, 545, 2)
cubo(22, 555)
cubo(39, 545, 2)
cubo(39, 709, 2)
cubo(39, 719)
cubo(39, 724)

escada(562, 4)
escada(594, 4, invertida=True)
escada(620, 4, final_duplicado=True)
escada(654, 4, invertida=True)
escada(763, 8, final_duplicado=True)
escada(835, 1)

bandeira(56, 835)
castelo(55, 852)

with open("meta.asm", "w", encoding="utf-8") as arquivo:
    arquivo.write(".data 0x10056C00\n")
    for linha in data:
        arquivo.write(".word")
        for celula in linha:
            arquivo.write(f" {celula}")
        arquivo.write("\n")