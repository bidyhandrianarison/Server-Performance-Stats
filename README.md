# Server Performance Stats

Un script Bash léger qui affiche un aperçu des ressources d’un serveur Linux : utilisation CPU, mémoire, disque et processus les plus consommateurs.

- Page du projet : https://roadmap.sh/projects/server-stats
- Code source : https://github.com/bidyhandrianarison/Server-Performance-Stats

## Prérequis

- Linux avec Bash
- Les commandes `free`, `df`, `ps`, `sort`, `head`, `top` et `awk` (généralement présentes sur les distributions Linux courantes)

Le script cible Linux. Il utilise `/` pour mesurer le système de fichiers racine.

## Utilisation

Depuis le répertoire du projet :

```bash
chmod +x server-stats.sh
./server-stats.sh
```

Il est aussi possible de le lancer sans modifier ses permissions :

```bash
bash server-stats.sh
```

## Informations affichées

- **CPU** : pourcentage d’utilisation totale, calculé à partir de deux relevés de `top`.
- **Mémoire** : valeurs `total`, `used`, `free` et `available` de `free -h`, puis pourcentage utilisé.
- **Disque** : espace total, utilisé et disponible, ainsi que le pourcentage utilisé pour `/`.
- **Processus** : les cinq premières lignes triées par `%CPU`, puis par `%MEM`, avec leur PID et leur commande.

Les valeurs CPU et mémoire varient au moment de l’exécution. Les colonnes `used` et `available` de `free` ont des significations différentes sous Linux : `available` estime la mémoire encore disponible pour de nouveaux programmes, en tenant compte de la mémoire récupérable par le système.

## Limites

- La sortie de `top` peut varier selon la distribution et sa version ; le calcul CPU suppose le format courant de `top` fourni par `procps`.
- Le classement des processus dépend du format de `ps` et des droits de l’utilisateur qui lance le script. Certains processus peuvent être masqués ou afficher un nom tronqué.
- Le script fournit un instantané simple, pas une surveillance continue ni un diagnostic approfondi.
