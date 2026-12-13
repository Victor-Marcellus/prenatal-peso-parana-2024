# Pré-natal e peso ao nascer no Paraná, 2024

O número de consultas de pré-natal está associado ao baixo peso ao nascer (menos de 2.500 g)?

## Principais resultados

Entre nascimentos únicos e a termo (37 a 41 semanas):

- Baixo peso em **3,3%** dos casos com 7 ou mais consultas
- Baixo peso em **8,1%** dos casos sem pré-natal
- Ajustando por idade e escolaridade da mãe, a chance sem pré-natal foi cerca de **2,4 vezes** maior que a referência (7 ou mais consultas)

O estudo é observacional: mostra associação, não causa.

**[Ler o relatório completo (PDF)](relatorio_prenatal.pdf)**

## Dados e métodos

- **Fonte:** SINASC/DATASUS, dados públicos
- **Métodos:** análise descritiva, qui-quadrado e regressão logística
- **Ferramentas:** R, microdatasus, dplyr, ggplot2 e Quarto

## Como reproduzir

1. Rode `01_preparar_dados.R` para baixar e limpar os dados
2. Renderize `relatorio_prenatal.qmd`

## Autor

Víctor Marcellus, graduando em Estatística
