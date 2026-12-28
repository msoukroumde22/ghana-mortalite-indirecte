source("outils.R")
source("trussell.R")
d <- read.csv("data/rapport.csv")
u <- read.csv("data/unicef.csv")

# Les sept durées de chaque sexe suffisent à retrouver P1/P2 et P2/P3, puis à les revérifier
for (s in unique(d$sexe)) {
  k <- d$sexe == s
  r <- unname(coef(lm(I(d$duree[k] - B[, 1]) ~ 0 + B[, 2:3])))
  cat(sprintf("%s : P1/P2 = %.4f, P2/P3 = %.4f\n", s, r[1], r[2]))
  for (i in 1:7) controle(paste("Durée", s, ages[i]), d$duree[k][i], duree(r)[i], .001)
  # 5q0 déduit de 1q0 par décalage logit constant (table-type Nord)
  v <- which(k & d$age != "15-19")
  ecart <- mean(logit(d$q5[v]) - logit(d$q1[v]))
  d$q5_recalcule[k] <- antilogit(logit(d$q1[k]) + ecart)
  for (i in which(k)) controle(paste("5q0", s, d$age[i]), d$q5[i], d$q5_recalcule[i], .0002)
}
# La valeur aberrante des garçons de 15-19 ans : antilogit appliqué à 1q0 au lieu de son logit
controle("Origine du 0,525 (garçons 15-19)", .52510523, antilogit(d$q1[8]), 1e-6)

# Le 17 septembre 2022 vaut 2022,71 et non 2022,7965
d$date_corrigee <- 2022 + 259 / 365 - d$duree
d$q1 <- 1000 * d$q1; d$q5_corrige <- 1000 * d$q5_recalcule
write.csv(transform(d[c("sexe", "age", "date_corrigee", "q1", "q5_corrige")], date_corrigee = round(date_corrigee, 2), q1 = round(q1, 1), q5_corrige = round(q5_corrige, 1)), "resultats/estimations.csv", row.names = FALSE)

# 15-19 ans écartés, comme dans le rapport : estimation peu fiable à cet âge
g <- rbind(data.frame(sexe = d$sexe, t = d$date_corrigee, q = d$q5_corrige, s = "Estimation indirecte")[d$age != "15-19", ], data.frame(sexe = u$sexe, t = u$annee, q = u$q5, s = "UNICEF"))
figure(ggplot(g, aes(t, q, colour = s)) + geom_line(linewidth = 1) + geom_point(size = 2) + facet_wrap(~sexe) + scale_colour_manual(values = c(BLEU, ORANGE), name = NULL) +
  expand_limits(y = 0) + theme(legend.position = "bottom") + labs(title = "Ghana, mortalité avant 5 ans : méthode indirecte et UNICEF", x = NULL, y = "Décès pour 1 000 naissances"), "mortalite_ghana.png")
an <- c("20-24" = 2020, "25-29" = 2018, "30-34" = 2016, "35-39" = 2014, "40-44" = 2012, "45-49" = 2009)
o <- d[d$age != "15-19", ]; o$annee <- an[o$age]
o <- merge(o[c("sexe", "annee", "q1", "q5_corrige")], u, by = c("sexe", "annee"), suffixes = c("", "_unicef"))
o$ecart_q5 <- o$q5_corrige - o$q5
write.csv(o, "resultats/comparaison_unicef.csv", row.names = FALSE)
finir()
