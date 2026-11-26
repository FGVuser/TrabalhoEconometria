Retornos Salariais do Ensino Médio Técnico vs. Ensino Superior no Brasil (2024)

Autores: Rodrigo Catap Gabrielli e Thomaz Ribeiro de Queiroz
Disciplina: Econometria I (FGV EESP)

Este repositório reúne o código em R e as bases complementares usadas no trabalho final da disciplina.

O que tem aqui
trabalhoecono.R: script em R com a leitura da PNAD Contínua, limpeza da amostra (205.977 observações válidas), estatísticas descritivas, estimação dos 6 modelos de MQO, testes de Breusch-Pagan e cálculo dos erros-padrão robustos de White (HC1).
dicionario2.txt: arquivo de layout exigido pela função PNADcIBGE::read_pnadc() para ler os microdados da PNAD Contínua em largura fixa.
dados/finbraRREO.csv: despesas estaduais liquidadas na função Educação e suas subfunções (SICONFI/FINBRA, RREO Anexo 02, 3º bimestre de 2024), usadas na análise descritiva por UF (Tabela 4).
dados/Sinopse_Estatistica_da_Educação_Basica_2024.xlsx: Sinopse Estatística da Educação Básica 2024 do INEP (aba Educação Profissional 1.30), usada para levantar as matrículas no ensino profissional por UF.
dados/Sinopse_Educação_Superior_Municipio_2024.xlsx: Sinopse Estatística da Educação Superior 2024 do INEP (aba 5.1), usada para levantar as matrículas no ensino superior por UF.
Como rodar o código em R (regressões da PNAD Contínua)

O arquivo bruto da PNAD Contínua (PNADC_2024_trimestre2.txt) tem 3,11 GB, o que passa do limite de 100 MB por arquivo do GitHub. Por isso, ele não está aqui no repositório.

Para rodar o trabalhoecono.R do início ao fim:

Baixe os microdados da PNAD Contínua do 2º trimestre de 2024 no site do IBGE:
https://www.ibge.gov.br/estatisticas/sociais/trabalho/17270-pnad-continua.html
Extraia o arquivo PNADC_2024_trimestre2.txt no seu computador.
Abra o trabalhoecono.R e atualize os caminhos das linhas setwd(), microdata e input_ (apontando para o dicionario2.txt deste repositório).
Instale os pacotes necessários, caso ainda não tenha:
r
install.packages(c("PNADcIBGE", "dplyr", "readxl", "AER", "ggplot2", "knitr"))
Execute o trabalhoecono.R em uma sessão limpa do R/RStudio.
Como reproduzir a análise descritiva de gastos e matrículas (Seção 4.3 / Tabela 4)

A comparação entre retornos salariais, matrículas e orçamento estadual não foi rodada no R. Como são poucas contas agregadas por UF (27 estados + DF), fizemos essa parte diretamente em planilha (Excel/Calc) usando os arquivos que já estão na pasta dados/. Se você quiser refazer os números passo a passo, basta seguir a ordem abaixo:

1. Gastos estaduais (dados/finbraRREO.csv)
Abra o arquivo dados/finbraRREO.csv no Excel ou LibreOffice Calc (separador ponto e vírgula, codificação UTF-8/Latin1 conforme sua versão).
Filtre os registros referentes aos 26 governos estaduais e ao Distrito Federal (esfera estadual) e selecione a coluna de despesas liquidadas até o 3º bimestre de 2024 (1º semestre de 2024).
Para cada UF, separe três valores de despesa liquidada:
Total da função Educação (função 12).
Subfunção Ensino Profissional (subfunção 363).
Subfunção Ensino Superior (subfunção 364).
Calcule os dois indicadores de participação orçamentária por estado (colunas Orç. Prof. (%) e Orç. Sup. (%) da Tabela 4):
Orç. Prof. (%) = (Despesa liquidada em Ensino Profissional / Despesa total liquidada em Educação) * 100
Orç. Sup. (%) = (Despesa liquidada em Ensino Superior / Despesa total liquidada em Educação) * 100
Para obter o total nacional (linha BR) e a fatia de cada estado no gasto do país nessa área (citada no texto, como o peso de São Paulo e Minas Gerais), some as despesas liquidadas das 27 UFs e divida o gasto de cada estado por essa soma.
2. Matrículas (dados/Sinopse_Estatistica_da_Educação_Basica_2024.xlsx e dados/Sinopse_Educação_Superior_Municipio_2024.xlsx)
Na planilha Sinopse_Estatistica_da_Educação_Basica_2024.xlsx, abra a aba Educação Profissional 1.30 e copie por UF o total de matrículas no ensino profissional (todas as redes) e também o total apenas da rede estadual.
Na planilha Sinopse_Educação_Superior_Municipio_2024.xlsx, abra a aba 5.1 para pegar o total de matrículas no ensino superior por UF e comparar a proporção nacional entre universitários e alunos do ensino profissional.
Para calcular a coluna Mat. Téc./10 mil da Tabela 4, divida o total de matrículas em educação profissional (todas as redes) pela população da respectiva UF (dados populacionais do IBGE para 2024) e multiplique por 10.000.
Para comparar o gasto por aluno da própria rede estadual (citado no texto da Seção 4.3), divida a despesa liquidada pelo governo estadual no FINBRA (em Ensino Profissional e em Ensino Superior) pelas matrículas correspondentes da rede estadual.
3. Cruzamento com os retornos do Modelo 4

Por fim, copie os retornos percentuais estimados no R para cada UF (100 * (exp(coef(modelo4)) - 1)) e junte na mesma tabela com as colunas calculadas nos passos 1 e 2 (Mat. Téc./10 mil, Orç. Prof. (%) e Orç. Sup. (%)), chegando exatamente à Tabela 4 do relatório.
