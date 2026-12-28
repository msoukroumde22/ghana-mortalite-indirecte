# Ghana : estimation indirecte de la mortalité des enfants

EDS 2022, méthode de Brass dans sa version Trussell, table-type Princeton Nord. Travail de Master 1 de démographie (ISSP, Université Joseph Ki-Zerbo), avec Mohammed Sanfo.

**[Voir tous les résultats : tableaux, tests et interprétation](RESULTATS.md)**

![Mortalité avant 5 ans](resultats/mortalite_ghana.png)

**Résultat.** La mortalité avant 5 ans des filles baisse d'environ 64 à 37 pour 1 000 entre 2009 et 2020, en ligne avec l'UNICEF. Chez les garçons, le dernier point remonte à 63, mais il repose sur des mères de 20-24 ans et reste fragile.

**Corrections au rapport**
- Le 5q0 des garçons de mères de 15-19 ans vaut 0,076 et non 0,525. L'antilogit avait été appliqué à 1q0 au lieu de son logit. Les autres lignes de cette colonne du tableau des dates ont la même erreur.
- Le 17 septembre 2022 correspond à 2022,71 et non 2022,80. Les dates de référence reculent d'un mois.

**Données.** Même règle que pour le Togo : `microdonnees.R` attend le fichier femmes de l'EDS 2022 et s'arrête aux q(x) de Trussell. Il a été testé sur des données simulées.

## Lancer

```
Rscript installer.R
Rscript analyse.R
Rscript graphiques.R
```

`resultats/controles.csv` compare chaque valeur recalculée à celle du rapport.
