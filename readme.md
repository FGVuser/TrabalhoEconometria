Trabalho Empírico — Econometria I: Impacto do Ensino Técnico na Renda

Repositório do projeto empírico da disciplina Econometria I, utilizando microdados da PNAD Contínua (IBGE — 2º trimestre de 2024) em corte transversal (cross-section), dados fiscais estaduais (FINBRA/SICONFI) e sinopses de matrículas (INEP), com estimações em R.

Estrutura do Repositório

.
├── .gitignore
├── README.md
├── dados/
│   ├── dicionario2.txt
│   └── finbraRREO.csv
└── scripts/
    └── trabalhoecono.R


Nota sobre arquivos grandes: Os microdados da PNAD Contínua (PNADC_2024_trimestre2.txt) e as Sinopses Estatísticas do INEP (*.xlsx, 76 MB e 85 MB) não estão versionados neste repositório por excederem os limites práticos de upload do GitHub e estão listados no .gitignore.

Como Baixar as Bases Externas (2024)

1. PNAD Contínua — 2º Trimestre de 2024 (IBGE)

Acesse o diretório oficial de microdados trimestrais de 2024 no FTP do IBGE:

Microdados PNAD Contínua Trimestral 2024 (IBGE)

Página geral da pesquisa: PNAD Contínua — IBGE

Baixe o arquivo compactado referente ao 2º trimestre de 2024 (PNADC_022024_*.zip).

Extraia o arquivo .txt dos microdados para uma pasta local (por exemplo, dentro de dados/).

2. Sinopses Estatísticas da Educação Básica e Superior — 2024 (INEP)

Acesse o portal oficial de dados abertos do INEP:

Sinopses Estatísticas da Educação Básica e Superior (INEP)

Baixe as sinopses de 2024 referentes à Educação Básica (Sinopse_Estatistica_da_Educação_Basica_2024.xlsx) e à Educação Superior (Sinopse_Educação_Superior_Municipio_2024.xlsx) e salve-as em dados/.

Pré-requisitos e Pacotes em R

O script principal (scripts/trabalhoecono.R) utiliza os seguintes pacotes do R:

install.packages(c("PNADcIBGE", "dplyr", "readxl", "AER", "ggplot2", "knitr"))


Como Executar

Clone este repositório (ou baixe os arquivos) para o seu computador.

Baixe e extraia os microdados da PNAD Contínua (2º trim./2024) conforme as instruções acima.

Abra scripts/trabalhoecono.R no RStudio e atualize os caminhos locais nas primeiras linhas (setwd(...), microdata = ... e input_ = ...) para apontar para o diretório onde você salvou os microdados e o arquivo dados/dicionario2.txt.

Execute o script em ordem para reproduzir a leitura da base, construção das variáveis, estimações de MQO, testes de heterocedasticidade (bptest) e erros-padrão robustos (coeftest com vcovHC).
