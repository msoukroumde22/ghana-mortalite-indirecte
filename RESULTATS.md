# Résultats détaillés

Mortalité des enfants au Ghana, estimée à partir du nombre d'enfants nés et survivants déclaré par les femmes (EDS 2022).

## 1. Principe

La part d'enfants décédés est convertie en probabilité de décès par les coefficients de Trussell (table-type Princeton Nord). Plus la mère est âgée, plus l'estimation renvoie loin dans le passé. Les rapports de parité retrouvés sont :

|  | P1/P2 | P2/P3 |
|---|---:|---:|
| Filles | 0,170 | 0,449 |
| Garçons | 0,176 | 0,441 |

## 2. Estimations

Décès pour 1 000 naissances. Les dates sont corrigées d'un mois par rapport au rapport.

| Sexe | Âge de la mère | Date de référence | Avant 1 an | Avant 5 ans |
|---|---:|---:|---:|---:|
| Filles | 15-19 | 2021,57 | 49,2 | 80,0 |
| Filles | 20-24 | 2020,38 | 22,2 | 36,8 |
| Filles | 25-29 | 2018,70 | 24,5 | 40,4 |
| Filles | 30-34 | 2016,71 | 27,8 | 45,8 |
| Filles | 35-39 | 2014,48 | 29,6 | 48,8 |
| Filles | 40-44 | 2011,99 | 35,4 | 58,0 |
| Filles | 45-49 | 2009,14 | 39,0 | 63,7 |
| Garçons | 15-19 | 2021,52 | 50,3 | 76,0 |
| Garçons | 20-24 | 2020,35 | 41,3 | 62,7 |
| Garçons | 25-29 | 2018,72 | 30,5 | 46,6 |
| Garçons | 30-34 | 2016,80 | 38,2 | 58,2 |
| Garçons | 35-39 | 2014,65 | 35,1 | 53,5 |
| Garçons | 40-44 | 2012,23 | 43,4 | 65,8 |
| Garçons | 45-49 | 2009,40 | 46,7 | 70,8 |

Les lignes 15-19 ans sont données pour information. À cet âge, les mères sont peu nombreuses et leurs enfants courent un risque plus élevé, ce qui gonfle l'estimation.

## 3. Tendances

- **Filles.** Baisse régulière, de 64 à 37 décès avant 5 ans pour 1 000 entre 2009 et 2020 (-42 %).
- **Garçons.** De 71 à 47 entre 2009 et 2018 (-34 %), puis une remontée à 63 en 2020.
- **Écart entre sexes.** Hors 15-19 ans, les garçons meurent davantage que les filles à toutes les dates, ce qui est attendu.

![Mortalité avant 5 ans](resultats/mortalite_ghana.png)

## 4. Comparaison avec l'UNICEF

| Sexe | Année | Avant 1 an | UNICEF | Avant 5 ans | UNICEF | Écart avant 5 ans |
|---|---:|---:|---:|---:|---:|---:|
| Filles | 2009 | 39,0 | 42,0 | 63,7 | 63,1 | 0,6 |
| Filles | 2012 | 35,4 | 37,2 | 58,0 | 54,2 | 3,8 |
| Filles | 2014 | 29,6 | 34,5 | 48,8 | 49,1 | -0,4 |
| Filles | 2016 | 27,8 | 32,0 | 45,8 | 44,9 | 0,9 |
| Filles | 2018 | 24,5 | 29,7 | 40,4 | 41,0 | -0,5 |
| Filles | 2020 | 22,2 | 27,5 | 36,8 | 37,3 | -0,5 |
| Garçons | 2009 | 46,7 | 52,6 | 70,8 | 76,3 | -5,5 |
| Garçons | 2012 | 43,4 | 46,8 | 65,8 | 66,0 | -0,2 |
| Garçons | 2014 | 35,1 | 43,4 | 53,5 | 60,2 | -6,8 |
| Garçons | 2016 | 38,2 | 40,5 | 58,2 | 55,4 | 2,9 |
| Garçons | 2018 | 30,5 | 37,7 | 46,6 | 50,7 | -4,1 |
| Garçons | 2020 | 41,3 | 35,0 | 62,7 | 46,5 | 16,2 |

- Pour les filles, l'écart avant 5 ans ne dépasse pas 4 points.
- Avant un an, l'estimation indirecte est plus basse que l'UNICEF sur onze points sur douze. Le partage entre 0-1 an et 1-4 ans dépend de la table-type choisie, et le modèle Nord place relativement plus de décès après un an.
- Le point des garçons en 2020 s'écarte de 16 points. Il repose sur les mères de 20-24 ans et n'apparaît ni chez les filles, ni dans les données de l'UNICEF. Rien ne permet d'y voir une vraie hausse de la mortalité.

![Mortalité avant un an](resultats/infantile.png)

Décès avant un an pour 1 000 naissances. L'estimation indirecte est presque toujours un peu plus basse que celle de l'UNICEF.

Le rapport décrivait aussi une hausse chez les filles en 2020. Les chiffres montrent au contraire une baisse.

## 5. Non reproduit

Les résultats par niveau de vie et par instruction de la mère n'existaient que sous forme de graphiques. Ils demandent les microdonnées (`microdonnees.R`). Voici les figures du rapport.

![Mortalité selon l'instruction](resultats/rapport_instruction.png)

Figures du rapport : mortalité avant un an selon l'instruction et l'âge de la mère, filles à gauche, garçons à droite. En bleu sans instruction, en orange primaire, en gris secondaire, en jaune supérieur. Les pics du niveau supérieur viennent sans doute d'effectifs très faibles.

![Mortalité selon le niveau de vie](resultats/rapport_niveau_de_vie.png)

Mortalité avant un an selon le niveau de vie, hommes à gauche, femmes à droite. Les courbes se croisent sans ordre clair. La courbe « moyen », presque nulle à tous les âges, est peu crédible et reste à vérifier sur les microdonnées.
