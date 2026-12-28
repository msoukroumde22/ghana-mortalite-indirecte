library(ggplot2)

gu <- read.csv("resultats/comparaison_unicef.csv")
C <- list(bg = "white", gr = "#e6e6e6", ink = "#222222", mu = "#666666", a = "#1f7a5c", b = "#d9722e", c = "#1f5a94", z = "#b5b5b5", lo = "#f8e6d2", hi = "#a33d14")
th <- theme_minimal(base_size = 17) + theme(
  plot.background = element_rect(fill = C$bg, colour = NA), panel.grid.major = element_line(colour = C$gr, linewidth = .4), panel.grid.minor = element_blank(), text = element_text(colour = C$ink), axis.text = element_text(colour = C$mu),
  strip.text = element_text(colour = C$ink, hjust = 0), legend.position = "top", legend.justification = "left", legend.title = element_blank(), plot.margin = margin(16, 22, 12, 16)
)
enregistrer <- function(p, n, h = 5) ggsave(paste0("resultats/", n, ".png"), p, width = 9, height = h, dpi = 130, bg = "white")

q <- rbind(data.frame(x = gu$annee, v = gu$q1, s = gu$sexe, k = "Brass-Trussell"), data.frame(x = gu$annee, v = gu$q1_unicef, s = gu$sexe, k = "UNICEF"))
q$s <- ifelse(q$s == "Filles", "Filles / Girls", "Garçons / Boys")
enregistrer(ggplot(q, aes(x, v, colour = k)) +
  geom_line(linewidth = 1.5) +
  geom_point(size = 3) +
  facet_wrap(~s) +
  expand_limits(y = 0) +
  scale_x_continuous(breaks = c(2010, 2015, 2020)) +
  scale_colour_manual(values = c(C$a, C$b)) +
  labs(x = NULL, y = NULL) +
  th, "infantile")
