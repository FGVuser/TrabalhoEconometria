library("PNADcIBGE")
library("dplyr")
library("readxl")
library("AER")
library("ggplot2")
library("knitr")
setwd("C:\\Users\\queir\\OneDrive\\Desktop\\Trabalho Econometria")

#Pegando os dados da PNAD 2tri de 2024

dados <- read_pnadc(
  microdata = "C:\\Users\\queir\\OneDrive\\Desktop\\Trabalho Econometria\\PNADC_2024_trimestre2_20260619\\PNADC_2024_trimestre2.txt",
  input_ = "C:\\Users\\queir\\OneDrive\\Desktop\\Trabalho Econometria\\Dicionario2.txt"
)

# Verifica o tipo atual da variável
class(dados$UF)

# Converte para fator
dados$UF_fator <- as.factor(dados$UF)

# Inspeciona as categorias (níveis) existentes
levels(dados$UF_fator)

# 1. Selecionar todas as variáveis de interesse com seus identificadores
df_base <- dados %>%
  select(
    # Identificadores Domiciliares
    UPA = UPA,
    painel = V1014,
    num_domicilio = V1008,
    condicao_domicilio = V2005,
    
    # Geográfico e Amostragem
    UF = UF,
    peso_amostral = V1028,
    UF_fator = UF_fator,
    
    # Demografia e Origem
    idade = V2009,
    sexo = V2007,
    raca = V2010,
    rede_ensino_medio = V3018,
    
    # Educação Geral do Indivíduo
    nivel_instrucao = VD3004,
    
    # Bloco Ensino Técnico (incluindo versões originais e atualizadas do dicionário)
    freq_tecnico_atual = V3019A,      # Frequenta técnico/magistério atualmente (substitui V3019)
    fez_tecnico_ant = V3021A,         # Frequentou técnico/magistério anteriormente (substitui V3021)
    modalidade_tecnico = V3022C,      # Modalidade do curso técnico anterior (substitui V3022)
    concluiu_tecnico = V3023A,        # Concluiu o curso técnico anterior (substitui V3023)
    
    # Mercado de Trabalho e Renda (Trabalho Principal compatibilizado)
    status_ocupacao = VD4002,
    renda_mensal = VD4016,            # Rendimento habitual do trabalho principal
    horas_trabalhadas = V4039         # Horas habituais no trabalho principal (compatível com VD4016)
  )

# 2. Criar a base de referência com a escolaridade dos pais/responsáveis
df_pais <- df_base %>%
  filter(condicao_domicilio %in% c("01", "02")) %>%
  select(UPA, painel, num_domicilio, educ_pais = nivel_instrucao) %>%
  distinct(UPA, painel, num_domicilio, .keep_all = TRUE)

# 3. Cruzar a escolaridade dos pais e calcular renda/hora a partir de df_final
df <- df_base %>%
  left_join(df_pais, by = c("UPA", "painel", "num_domicilio")) %>%
  mutate(
    horas_mensais = horas_trabalhadas * (52 / 12),
    renda_hora = if_else(horas_trabalhadas > 0, renda_mensal / horas_mensais, NA_real_)
  )

#tratando dummies
df <- df %>%
  mutate(
    # Dummies de Ensino Superior
    d_fez_faculdade = if_else(nivel_instrucao %in% c("6", "7"), 1, 0, missing = 0),
    d_concluiu_faculdade = if_else(nivel_instrucao == "7", 1, 0, missing = 0),
    
    # Dummies de Ensino Técnico
    d_fez_tecnico_ant = if_else(fez_tecnico_ant == "1", 1, 0, missing = 0),
    d_concluiu_tecnico = if_else(concluiu_tecnico == "1", 1, 0, missing = 0),
    d_tec_integrado   = if_else(modalidade_tecnico == "2", 1, 0, missing = 0),
    d_tec_concomitante = if_else(modalidade_tecnico == "3", 1, 0, missing = 0),
    d_tec_subsequente  = if_else(modalidade_tecnico == "1", 1, 0, missing = 0),
  
    
    # Controles Demográficos e Socioeconômicos
    d_homem = if_else(sexo == "1", 1, 0),
    d_branco = if_else(raca %in% c("1", "3"), 1, 0),
    d_escola_publica = if_else(rede_ensino_medio == "2", 1, 0),
    d_pais_superior = if_else(educ_pais == "7", 1, 0),
    d_ocupado = if_else(status_ocupacao == "1", 1, 0),
  )







################################################################################


#Definição dos modelos:


modelo1 <- lm(log(df$renda_hora) ~ df$d_fez_tecnico_ant + df$d_fez_faculdade)
summary(modelo1)

modelo2 <- lm(
  log(renda_hora) ~ d_fez_tecnico_ant + d_fez_faculdade + d_branco + 
    idade + I(idade^2) + d_homem,
  data = df
)
summary(modelo2)

modelo3 <- lm(
  log(renda_hora) ~ d_fez_tecnico_ant +d_fez_faculdade + d_fez_tecnico_ant:d_fez_faculdade,
  data = df
)
summary(modelo3)


modelo4 <- lm(
  log(renda_hora) ~ UF_fator / (d_fez_tecnico_ant * d_fez_faculdade),
  data = df
)
summary(modelo4)

modelo5 <- lm(
  log(renda_hora) ~ d_tec_integrado + d_tec_concomitante + d_tec_subsequente + d_fez_faculdade,
  data = df
)
summary(modelo5)

modelo6 <- lm(
  log(renda_hora) ~ d_tec_integrado + d_tec_concomitante + d_tec_subsequente + d_fez_faculdade
  + d_tec_integrado:d_fez_faculdade + d_tec_concomitante:d_fez_faculdade + d_tec_subsequente:d_fez_faculdade,
  data = df
)
summary(modelo6)

#Testes de robustez a heterocedasticidade


#Breusch-Pagan
bptest(modelo1)
bptest(modelo2)
bptest(modelo3)
bptest(modelo4)
bptest(modelo5)
bptest(modelo6)


#Regressões robustas a heterocedasticidade
coeftest(modelo1, vcov. = vcovHC(modelo1, type = "HC1"))
coeftest(modelo2, vcov. = vcovHC(modelo2, type = "HC1"))
coeftest(modelo3, vcov. = vcovHC(modelo3, type = "HC1"))
coeftest(modelo4, vcov. = vcovHC(modelo4, type = "HC1"))
coeftest(modelo5, vcov. = vcovHC(modelo5, type = "HC1"))
coeftest(modelo6, vcov. = vcovHC(modelo6, type = "HC1"))

#Plot das tabelas

# Estatísticas descritivas (Tabela 1)
df_valid <- df %>%
  filter(!is.na(renda_hora), renda_hora > 0) %>%
  select(UF_fator, renda_hora, renda_mensal, horas_trabalhadas,
         d_fez_tecnico_ant, d_fez_faculdade, d_tec_integrado,
         d_tec_concomitante, d_tec_subsequente, idade, d_homem, d_branco)

summary(df_valid)

#tabela 3

df_valid %>%
  group_by(d_fez_tecnico_ant, d_fez_faculdade) %>%
  summarise(N = n(),
            across(c(renda_hora, renda_mensal, horas_trabalhadas, idade, d_homem, d_branco),
                   list(media = mean, dp = sd)),
            .groups = "drop")
table(df_valid$UF_fator)

100 * (exp(coef(modelo4)) - 1)




