# Preparação dos dados: SINASC, Paraná, 2024
# Gera o arquivo sinasc_final.rds, usado pelo relatorio_prenatal.qmd

# ---- 1. Pacotes ----
# Instalar só na primeira vez:
# install.packages(c("microdatasus", "dplyr"))
library(microdatasus)
library(dplyr)

# ---- 2. Download (só se o arquivo ainda não existir) ----
if (!file.exists("sinasc_pr_2024_bruto.rds")) {
  bruto <- fetch_datasus(
    year_start = 2024,
    year_end = 2024,
    uf = "PR",
    information_system = "SINASC",
    vars = c("IDADEMAE", "ESCMAE2010", "GRAVIDEZ",
             "GESTACAO", "CONSULTAS", "PESO")
  )
  saveRDS(bruto, "sinasc_pr_2024_bruto.rds")
}
bruto <- readRDS("sinasc_pr_2024_bruto.rds")

# ---- 3. Processamento ----
dados <- process_sinasc(bruto, municipality_data = FALSE)

# O peso veio vazio após o processamento, então é copiado da base bruta
stopifnot(nrow(bruto) == nrow(dados))
dados$PESO <- as.numeric(bruto$PESO)

# ---- 4. Organização das variáveis ----
limpa <- dados %>%
  mutate(
    idade = as.numeric(IDADEMAE),
    escolaridade = factor(ESCMAE2010,
      levels = c("0", "1", "2", "3", "4", "5"),
      labels = c("Sem escolaridade", "Fundamental I", "Fundamental II",
                 "Médio", "Superior incompleto", "Superior completo")),
    consultas = factor(CONSULTAS,
      levels = c("Nenhuma", "1 a 3 vezes", "4 a 6 vezes", "7 ou mais vezes")),
    gravidez = factor(GRAVIDEZ),
    gestacao = factor(GESTACAO),
    baixo_peso = factor(ifelse(PESO < 2500, "Sim", "Não"),
                        levels = c("Não", "Sim"))
  ) %>%
  select(idade, escolaridade, consultas, gravidez, gestacao,
         peso = PESO, baixo_peso)

# ---- 5. Limpeza ----
final <- limpa %>%
  filter(between(idade, 10, 55), between(peso, 300, 6500)) %>%
  na.omit()

# ---- 6. Salvamento ----
saveRDS(final, "sinasc_final.rds")
