# Trabalho Empírico — Econometria I: Impacto do Ensino Técnico na Renda

Repositório do projeto empírico da disciplina **Econometria I**, utilizando microdados da **PNAD Contínua (IBGE — 2º trimestre de 2024)** em corte transversal (*cross-section*) e estimações em **R**.

## Estrutura do Repositório

```text
.
├── .gitignore
├── README.md
├── dados/
│   ├── dicionario2.txt
│   ├── finbraRREO.csv
│   ├── Sinopse_Educação_Superior_Municipio_2024.xlsx
│   └── Sinopse_Estatistica_da_Educação_Basica_2024.xlsx
└── scripts/
    └── trabalhoecono.R
```

> **Nota sobre os microdados da PNAD Contínua:** O arquivo de microdados (`PNADC_2024_trimestre2.txt`) não está versionado neste repositório porque ultrapassa o limite de tamanho por arquivo do GitHub (100 MB) e está listado no `.gitignore`.

## Como Baixar os Microdados da PNAD Contínua (2º Trimestre de 2024)

1. Acesse o diretório oficial de microdados trimestrais de 2024 no FTP do IBGE:
   - [Microdados PNAD Contínua Trimestral 2024 (IBGE)](https://ftp.ibge.gov.br/Trabalho_e_Rendimento/Pesquisa_Nacional_por_Amostra_de_Domicilios_continua/Trimestral/Microdados/2024/)
   - Página geral da pesquisa: [PNAD Contínua — IBGE](https://www.ibge.gov.br/estatisticas/sociais/populacao/17270-pnad-continua.html?edicao=35627)
2. Baixe o arquivo compactado referente ao **2º trimestre de 2024** (`PNADC_022024_*.zip`).
3. Extraia o arquivo `.txt` dos microdados para uma pasta local (por exemplo, dentro de `dados/`).

## Pré-requisitos e Pacotes em R

O script principal (`scripts/trabalhoecono.R`) utiliza os seguintes pacotes do R:

```r
install.packages(c("PNADcIBGE", "dplyr", "readxl", "AER", "ggplot2", "knitr"))
```

## Como Executar

1. Clone este repositório (ou baixe os arquivos) para o seu computador.
2. Baixe e extraia os microdados do 2º trimestre de 2024 conforme as instruções acima.
3. Abra `scripts/trabalhoecono.R` no RStudio e **atualize os caminhos locais** nas primeiras linhas (`setwd(...)`, `microdata = ...` e `input_ = ...`) para apontar para o diretório onde você salvou os microdados e o arquivo `dados/dicionario2.txt`.
4. Execute o script em ordem para reproduzir a leitura da base, construção das variáveis, estimações de MQO, testes de heterocedasticidade (`bptest`) e erros-padrão robustos (`coeftest` com `vcovHC`).

## Observação sobre Tamanho dos Arquivos no GitHub

* Os arquivos `Sinopse_Educação_Superior_Municipio_2024.xlsx` (~76 MB) e `Sinopse_Estatistica_da_Educação_Basica_2024.xlsx` (~85 MB) estão abaixo do limite rígido de 100 MB do GitHub, mas acima do limite de aviso de 50 MB. Caso enfrente lentidão no `git push`, considere usar [Git LFS](https://www.google.com/search?q=https%3A%2F%2Fgit-lfs.com%2F) ou adicioná-los ao `.gitignore` com instruções de download direto do INEP.
