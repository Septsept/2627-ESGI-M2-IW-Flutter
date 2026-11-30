# [Nom de l'application]

> [Une phrase qui résume l'application : à qui elle sert et ce qu'elle permet de faire.]

> **Point de départ du projet Flutter.**
> Lisez d'abord les [consignes](docs/consignes.md), puis suivez le [guide de démarrage](docs/demarrage.md).
> Complétez ensuite ce README en remplaçant **tous les passages entre crochets**, et supprimez ce bloc.

## Auteur

| Nom     | Prénom | Compte GitHub |
| ------- | ------ | ------------- |
| Sileber | Yannis | @yann97one    |

## Présentation

**Problème ou besoin :** L'univers de Rick and Morty compte plus de 800 personnages, lieux et épisodes, difficiles à parcourir et à retrouver. L'application permet d'explorer facilement ces données, de rechercher un personnage et de garder ses préférés sous la main.

**Utilisateurs visés :** Les fans de la série, du curieux qui découvre l'univers au passionné qui cherche une information précise (origine d'un personnage, résidents d'un lieu, etc.), sur téléphone comme sur écran plus large.

**Fonctionnalités principales :**

- Parcourir la liste paginée des personnages et rechercher par nom, avec filtre par statut (vivant, mort, inconnu)
- Consulter la fiche détaillée d'un personnage (image, espèce, origine, épisodes) et naviguer vers les lieux associés
- Gérer une liste de favoris partagée entre les écrans
- Explorer les lieux et leurs résidents

## Captures d'écran

| [Écran 1]                                 | [Écran 2]                                 | [Écran 3]                                 |
| ----------------------------------------- | ----------------------------------------- | ----------------------------------------- |
| ![[Écran 1]](docs/captures/[fichier].png) | ![[Écran 2]](docs/captures/[fichier].png) | ![[Écran 3]](docs/captures/[fichier].png) |

## Écrans

| Écran     | Rôle                          | Fichier                      |
| --------- | ----------------------------- | ---------------------------- |
| [Accueil] | [Ce que l'utilisateur y fait] | `lib/screens/[fichier].dart` |
| [Liste]   | [...]                         | `lib/screens/[fichier].dart` |
| [Détail]  | [...]                         | `lib/screens/[fichier].dart` |
| [...]     | [...]                         | `lib/screens/[fichier].dart` |

## API utilisée

- **Nom :** Rick and Morty API
- **Documentation :** https://rickandmortyapi.com/documentation
- **Clé nécessaire :** Non. L'API est publique et ne demande aucune authentification, donc aucun secret n'est présent dans le dépôt.

| Méthode | Endpoint                      | Utilisé dans                           |
| ------- | ----------------------------- | -------------------------------------- |
| GET     | `/character?page=1&name=rick` | `lib/services/rick_morty_service.dart` |
| GET     | `/character/{id}`             | `lib/services/rick_morty_service.dart` |
| GET     | `/location?page=1`            | `lib/services/rick_morty_service.dart` |
| GET     | `/location/{id}`              | `lib/services/rick_morty_service.dart` |

## Architecture

```
lib/
├── main.dart
├── models/      [fichiers]
├── services/    [fichiers]
├── providers/   [fichiers]
├── screens/     [fichiers]
└── widgets/     [fichiers]
```

**État global :** [Quel(s) ChangeNotifier, quelles données ils contiennent, quels écrans les lisent ou les modifient.]

## Respect des exigences

| N°  | Exigence                             | Où dans le code              | Remarque                               |
| --- | ------------------------------------ | ---------------------------- | -------------------------------------- |
| E1  | 4 à 5 écrans minimum                 | [fichiers]                   | [nombre d'écrans]                      |
| E2  | Liste issue d'un webservice          | [fichier et widget]          | [gestion du chargement et des erreurs] |
| E3  | Écran de détail pour chaque élément  | [fichier]                    | [ce qui est passé à l'écran]           |
| E4  | État global avec Provider            | [fichier]                    | [données partagées]                    |
| E5  | Layouts                              | [écrans les plus travaillés] | [adaptation aux tailles d'écran]       |
| E6  | Stateful widget qui modifie le rendu | [fichier et widget]          | [ce qui change à l'écran]              |
| E7  | Navigation                           | [fichiers]                   | [données transmises]                   |

## Installation et lancement

Prérequis : Flutter 3.50.1.

```bash
git clone https://github.com/yann97one/2627-ESGI-M2-IW-Flutter-Yannis.git
cd rick_and_morty_index
flutter pub get
flutter run
```

[Précisions éventuelles : appareil conseillé, clé d'API à fournir, compte de test...]

## Difficultés rencontrées

- [Difficulté et solution trouvée]
- [Difficulté et solution trouvée]

## Pistes d'amélioration

- [Ce que vous ajouteriez avec plus de temps]
