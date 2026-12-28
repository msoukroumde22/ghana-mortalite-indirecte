# Usage : Rscript microdonnees.R chemin/GHIR8CFL.DTA (fichier femmes, accès sur demande : https://dhsprogram.com)
source("trussell.R")
suppressPackageStartupMessages(library(haven))
v <- c("v005", "v013", "v202", "v203", "v204", "v205", "v206", "v207", "v106", "v190")
ir <- as.data.frame(zap_labels(read_dta(commandArgs(trailingOnly = TRUE)[1], col_select = dplyr::all_of(v))))
w <- ir$v005 / 1e6
ir$n_G <- ir$v202 + ir$v204 + ir$v206; ir$dc_G <- ir$v206
ir$n_F <- ir$v203 + ir$v205 + ir$v207; ir$dc_F <- ir$v207

estimer <- function(i, s) {
  som <- function(x) tapply(x[i] * w[i], factor(ir$v013[i], 1:7), sum)
  P <- som(ir[[paste0("n_", s)]]) / som(rep(1, nrow(ir)))
  D <- som(ir[[paste0("dc_", s)]]) / som(ir[[paste0("n_", s)]])
  r <- rapports(P)
  data.frame(sexe = s, age = ages, P = round(P, 3), D = round(D, 4), x = x_enfant, qx = round(D * multiplicateur(r), 4), duree = round(duree(r), 2))
}
tous <- rep(TRUE, nrow(ir))
res <- rbind(estimer(tous, "G"), estimer(tous, "F"))
groupes <- do.call(rbind, lapply(c("v106", "v190"), function(g) do.call(rbind, lapply(sort(unique(ir[[g]])), function(m)
  rbind(cbind(groupe = g, modalite = m, estimer(ir[[g]] == m, "G")), cbind(groupe = g, modalite = m, estimer(ir[[g]] == m, "F")))))))
dir.create("resultats", showWarnings = FALSE)
write.csv(res, "resultats/micro_trussell.csv", row.names = FALSE)
write.csv(groupes, "resultats/micro_trussell_groupes.csv", row.names = FALSE)
print(res, row.names = FALSE)
