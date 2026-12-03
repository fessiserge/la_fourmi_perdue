# La Fourmi perdue

**Créateur :** serge landry Fessi

Une petite fourmi s'est perdue dans un labyrinthe. Elle doit ramasser toutes les miettes et les rapporter à la reine avant la fin du chrono, sans se faire attraper par les araignées. Le labyrinthe est différent à chaque partie, et sa taille, le nombre d'araignées et leur vitesse dépendent de la difficulté choisie.

Le projet se trouve dans le dossier `src`.

## Concepts utilisés

- Génération procédurale d'un labyrinthe (recursive backtracker)
- Recherche de chemin avec l'algorithme A*
- Machine à états finis
- Ligne de vue par lancer de rayon (ray casting)

### Génération procédurale : le recursive backtracker

La génération procédurale de labyrinthes est très utilisée dans le jeu vidéo. Il existe plusieurs algorithmes, par exemple l'algorithme de Prim ou celui de Wilson. J'ai choisi le recursive backtracker parce qu'il est simple à comprendre et qu'il produit de longs couloirs avec beaucoup de culs-de-sac, ce qui rend la recherche de la reine plus intéressante.

Le labyrinthe est généré au hasard au début de chaque partie.

L'algorithme part d'une grille entièrement remplie de murs. Il creuse une case de départ, puis choisit au hasard une case voisine qui n'a pas encore été visitée, casse le mur entre les deux et avance. Les cases parcourues sont gardées dans une pile. Lorsqu'aucune voisine n'est libre, l'algorithme dépile pour revenir en arrière (c'est le *backtracking*) et continue ailleurs. Quand la pile est vide, toutes les cases ont été creusées.

Le résultat est un labyrinthe parfait : il existe un seul chemin entre deux cases. J'ai profité de la pile pour placer la reine : la taille de la pile correspond à la distance depuis le départ, donc la reine est placée sur la case où la pile a été la plus grande, c'est-à-dire au bout du plus long chemin. Les cases du labyrinthe sont sur les tuiles impaires de la grille (`case * 2 + 1`) et les murs sur les tuiles paires.

![Labyrinthe généré](docs/labyrinthe.png)

*Figure 1 : un labyrinthe généré en mode Normal. La fourmi part en haut à gauche et la reine attend au bout du plus long chemin.*

**Source :** [Maze generation algorithm, Wikipédia](https://en.wikipedia.org/wiki/Maze_generation_algorithm) (section *Randomized depth-first search*).

### Recherche de chemin : l'algorithme A* (point saillant 2)

Les araignées trouvent le plus court chemin vers la fourmi grâce à un A* que j'ai écrit moi-même sur la grille du labyrinthe, sans utiliser la navigation intégrée de Godot. Le code se trouve dans `scripts/labyrinthe.gd` (fonction `chemin()`).

Pour chaque tuile, A* calcule `f = g + h`, où `g` est la distance déjà parcourue depuis le départ et `h` une estimation de la distance restante. J'utilise la distance de Manhattan (`|dx| + |dy|`), car les araignées se déplacent seulement dans 4 directions. À chaque tour, l'algorithme explore la tuile ouverte qui a le plus petit `f` et ignore les murs. Quand il atteint l'arrivée, il remonte le dictionnaire `venu_de` pour reconstruire le chemin.

Comme la fourmi bouge, l'araignée recalcule son chemin toutes les 0,5 seconde, puis avance de centre de tuile en centre de tuile.

```mermaid
flowchart LR
    A[Tuile de départ dans la liste ouverte] --> B[Prendre la tuile avec le plus petit f = g + h]
    B --> C{Est-ce l'arrivée ?}
    C -- Oui --> D[Remonter venu_de pour obtenir le chemin]
    C -- Non --> E[Ajouter ses voisines qui ne sont pas des murs]
    E --> B
```

*Figure 2 : le fonctionnement de l'algorithme A\* dans le projet.*

**Source :** [Introduction to the A* Algorithm, Red Blob Games](https://www.redblobgames.com/pathfinding/a-star/introduction.html).

### Machine à états finis

La fourmi et les araignées sont contrôlées par une machine à états.

- **Fourmi :** Idle (elle freine) et Walk (elle avance selon les touches).
- **Araignée :** Patrouille (elle va vers des cases au hasard), Poursuite (elle suit la fourmi avec A*) et Étourdie (après une morsure, elle s'arrête 2 secondes, ce qui laisse à la fourmi le temps de fuir).

```mermaid
stateDiagram-v2
    [*] --> Patrouille
    Patrouille --> Poursuite : voit la fourmi
    Poursuite --> Patrouille : ne la voit plus depuis 3 s
    Poursuite --> Etourdie : a mordu la fourmi
    Etourdie --> Patrouille : après 2 s
```

*Figure 3 : la machine à états des araignées.*



### Ligne de vue par lancer de rayon

Une araignée poursuit la fourmi seulement si elle la voit, un `RayCast2D` est dirigé vers la fourmi. Si le premier objet touché par le rayon est la fourmi et non un mur, et qu'elle est à moins de 160 pixels, l'araignée passe en Poursuite. Le joueur peut donc se cacher derrière un coin pour lui échapper.

![Ligne de vue des araignées](docs/ligne_de_vue.png)

*Figure 4 : le rayon de vision d'une araignée, visible avec F12.*

**Source :** [Documentation de Godot, RayCast2D](https://docs.godotengine.org/en/stable/classes/class_raycast2d.html) et notes de cours, *Ray casting*.

## Crédits


- Images de fond, tuiles et personnages : générés avec ChatGPT, puis découpés et adaptés
- Musique du menu : générée avec Suno

