def preencher_linha(linha, coluna_inicial, tamanho, cor):
    for i in range(tamanho):
        data[linha - 1][coluna_inicial - 1 + i] = cor

def preencher_coluna(coluna, linha_inicial, tamanho, cor):
    for i in range(tamanho):
        data[linha_inicial - 1 + i][coluna - 1] = cor

def preencher_em_celular(linha, coluna, cor):
    data[linha - 1][coluna - 1] = cor

def a(linha_inferior, coluna_esq):
    cor = "0xfa4546"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 3, 4, cor)

def b(linha_inferior, coluna_esq):
    cor = "0x06fbfe"
    preencher_linha(linha_inferior - 4, coluna_esq, 2, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_linha(linha_inferior, coluna_esq, 2, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 3, 3, cor)

def c(linha_inferior, coluna_esq):
    cor = "0xfcef2c"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)

def d(linha_inferior, coluna_esq):
    cor = "0x03fffd"
    preencher_linha(linha_inferior - 4, coluna_esq, 2, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_linha(linha_inferior, coluna_esq, 2, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 3, 3, cor)

def e(linha_inferior, coluna_esq):
    cor = "0xffee2f"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)

def f(linha_inferior, coluna_esq):
    cor = "0x02ef01"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)

def g(linha_inferior, coluna_esq):
    cor = "0x07fcff"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 2, 2, cor)

def i(linha_inferior, coluna_esq):
    cor = "0xffed31"
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)

def l(linha_inferior, coluna_esq):
    cor = "0xff4549"
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)

def m(linha_inferior, coluna_esq):
    cor = "0x01ee00"
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)
    preencher_linha(linha_inferior - 4, coluna_esq, 5, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 4, 5, cor)
    preencher_coluna(coluna_esq + 4, linha_inferior - 4, 5, cor)


def n(linha_inferior, coluna_esq):
    cor = "0x01ee00"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 3, 4, cor)

def o(linha_inferior, coluna_esq):
    cor = "0xffee2f"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 3, 4, cor)

def p(linha_inferior, coluna_esq):
    cor = "0x02feff"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 4, 3, cor)

def t(linha_inferior, coluna_esq):
    cor = "0x02ef01"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 1, linha_inferior - 3, 4, cor)

def s(linha_inferior, coluna_esq):
    cor = "0xff4546"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 4, 2, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 1, 2, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)

def r(linha_inferior, coluna_esq):
    cor = "0x02ee02"
    preencher_linha(linha_inferior - 4, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq, linha_inferior - 3, 4, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 4, 3, cor)
    preencher_linha(linha_inferior - 2, coluna_esq, 3, cor)
    preencher_em_celular(linha_inferior - 1, coluna_esq + 1, cor)
    preencher_em_celular(linha_inferior, coluna_esq + 2, cor)


def v(linha_inferior, coluna_esq):
    cor = "0xff4546"
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 4, 5, cor)

def u(linha_inferior, coluna_esq):
    cor = "0x02ef01"
    preencher_coluna(coluna_esq, linha_inferior - 4, 5, cor)
    preencher_linha(linha_inferior, coluna_esq, 3, cor)
    preencher_coluna(coluna_esq + 2, linha_inferior - 4, 5, cor)

def dot(linha_inferior, coluna_esq):
    cor = "0x01ffff"
    preencher_linha(linha_inferior, coluna_esq, 1, cor)

data = [["0x000000" for _ in range(128)] for _ in range(64)]

g(33, 48)
a(33, 52)
m(33, 56)
e(33, 62)

o(33, 67)
v(33, 71)
e(33, 75)
r(33, 79)

with open("tela_game_over.asm", "w", encoding="utf-8") as arquivo:
    arquivo.write(".data 0x100C4400\n")
    for linha in data:
        arquivo.write(".word")
        for celula in linha:
            arquivo.write(f" {celula}")
        arquivo.write("\n")