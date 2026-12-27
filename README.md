# 👵 Mamie, la coach sportive de T3 Code

> « Allez mon poussin, 10 squats pendant que l'ordi mouline ! »

**Mamie** est une petite grand-mère en pixel art, en survêtement de velours lavande, qui vit en bas de la barre latérale de [T3 Code](https://github.com/pingdotgg/t3code). Quand un agent travaille et que tu attends devant ton écran, elle se réveille et te propose un mini-exercice sans matériel. Elle parle français, avec ses expressions de grand-mère.

<p align="center">
  <img src="docs/images/mamie-squats.gif" alt="Mamie fait des squats et dit : Allez mon poussin, 10 squats pendant que l'ordi mouline !" width="320">
</p>

C'est un projet francophone : les textes de Mamie, ce README et l'installation sont en français.

---

## Sommaire

- [Comment ça marche](#comment-ça-marche)
- [Les 11 exercices](#les-11-exercices)
- [Installation](#installation)
- [Mettre à jour ou désinstaller](#mettre-à-jour-ou-désinstaller)
- [Questions fréquentes](#questions-fréquentes)

---

## Comment ça marche

### 1. Au repos, Mamie fait la sieste

Quand aucun agent ne travaille, Mamie fait la sieste, assise sur la ligne de la section **Settled**, sans bulle ni bruit. Survole-la pour voir ton compteur du jour. Clique dessus pour la réveiller et faire un exercice tout de suite.

<p align="center">
  <img src="docs/images/mamie-sieste.gif" alt="Mamie fait la sieste, des Zzz flottent au-dessus d'elle" width="320">
</p>

### 2. Un agent travaille ? Mamie se lève

Dès qu'un fil passe en **Working** depuis quelques secondes, Mamie te propose un exercice. Sa bulle affiche :

- le nom de l'exercice et l'objectif (« 10 reps », « 15 s »…) ;
- un décompte de **Préparation** : « 3, 2, 1, Partez ! » ;
- puis le **Chrono de série**, avec une barre de progression ;
- une phrase d'encouragement, choisie parmi plusieurs pour chaque exercice.

<p align="center">
  <img src="docs/images/mamie-pompes.gif" alt="Mamie fait des pompes au sol" width="320">
  <img src="docs/images/mamie-shadow-boxing.gif" alt="Mamie fait du shadow boxing" width="320">
</p>

Une série commencée va toujours jusqu'au bout, même si l'agent termine avant.

### 3. La Relance : « Alors mon poussin, c'est fait ? »

À la fin du chrono, Mamie met les mains sur les hanches et attend ta réponse (jusqu'à 60 secondes) :

| Bouton | Ce qu'il fait |
| --- | --- |
| **Fait !** | Mamie te félicite et compte ta série. Ensuite, elle se repose 2 minutes. |
| **Autre** | Elle passe à l'exercice suivant. |
| **Pause** | Elle retourne à sa sieste pendant 30 minutes. Clique sur elle pour la réveiller plus tôt. |

<p align="center">
  <img src="docs/images/mamie-relance.gif" alt="Mamie attend, mains sur les hanches, avec les boutons Fait !, Autre et Pause" width="320">
</p>

### 4. Bravo !

Chaque **Fait !** compte une série. Mamie tient les comptes : séries du jour (la journée bascule à 4 h du matin), total depuis le début, et ton exercice « chouchou ».

<p align="center">
  <img src="docs/images/mamie-bravo.gif" alt="Mamie fait la fête : Bravo mon poussin ! Mamie est fière de toi. 3e série aujourd'hui, 42 en tout" width="320">
</p>

Quand ton agent a fini ou attend ta réponse, Mamie te prévient d'une petite phrase, puis retourne à sa sieste.

---

## Les 11 exercices

Mamie propose toujours les exercices **dans le même ordre**. Deux exercices qui se suivent ne travaillent jamais la même partie du corps : jambes, haut du corps, gainage, cardio, mobilité. Quand le cycle est fini, elle recommence au début. Si tu fermes T3 Code, elle reprend là où tu t'étais arrêté.

<p align="center">
  <img src="docs/images/mamie-exercices.gif" alt="Les 11 exercices de Mamie, dans l'ordre du cycle" width="900">
</p>

| # | Exercice | Objectif | Partie du corps |
| --- | --- | --- | --- |
| 1 | Squats | 10 reps | Jambes |
| 2 | Pompes au sol | 8 reps | Haut du corps |
| 3 | Planche au sol | 20 s | Gainage |
| 4 | Jumping jacks | 15 reps | Cardio |
| 5 | Étirement dos & épaules | 15 s | Mobilité |
| 6 | Fentes alternées | 10 reps | Jambes |
| 7 | Shadow boxing | 15 s | Haut du corps |
| 8 | Genoux-coudes croisés | 12 reps | Gainage |
| 9 | Mountain climbers | 12 reps | Cardio |
| 10 | Mollets sur pointes | 15 reps | Jambes |
| 11 | Cercles de bras | 15 s | Haut du corps |

Quelques phrases de Mamie :

- « Le nez au ras du parquet, et on remonte ! »
- « Tiens bon, mon canard, ça ne mange pas de pain. »
- « Grimpe, mon chou, c'est l'ascension du mont Ventoux ! »
- « Déplie-moi ce dos de crevette, voyons ! »

---

## Installation

Mamie n'est pas un plugin officiel : T3 Code n'a pas encore de système de plugins. Elle s'installe sous forme d'**interface personnalisée**, une fonction prévue par T3 Code. Le script télécharge le code source officiel de T3 Code, y ajoute Mamie et construit l'interface sur ta machine. L'application T3 Code elle-même n'est pas modifiée.

### Ce qu'il te faut

- **T3 Code v0.1.18**, l'application de bureau ;
- **macOS ou Linux** (sous Windows, passe par WSL ; ce n'est pas testé) ;
- **[Git](https://git-scm.com)** ;
- **[Node.js](https://nodejs.org) 26** ou plus récent.

### Les 3 étapes

**1. Télécharge Mamie et lance l'installation** dans un terminal :

```bash
git clone https://github.com/guillaume-murat/mamie-t3code.git
cd mamie-t3code
./install.sh
```

Compte quelques minutes la première fois : le script télécharge et construit T3 Code. À la fin, il affiche le dossier à choisir, en général `~/.mamie-t3code/frontend`.

**2. Dans T3 Code**, ouvre le menu **Présentation → Utiliser une interface personnalisée…** (en anglais : *View → Use Custom Frontend…*).

**3. Choisis le dossier `~/.mamie-t3code/frontend`.** Mamie apparaît en bas de la barre latérale. 🎉

> 💡 Dans la fenêtre de choix sur macOS, appuie sur **Cmd + Maj + .** pour afficher les dossiers cachés (comme `.mamie-t3code`), ou sur **Cmd + Maj + G** pour taper le chemin directement.

---

## Mettre à jour ou désinstaller

**Mettre à jour Mamie :**

```bash
cd mamie-t3code
git pull
./install.sh
```

Puis, dans T3 Code : **Présentation → Recharger** (Cmd + R).

**T3 Code a été mis à jour ?** Chaque version de T3 Code demande son propre patch, rangé dans [`patches/`](patches/). Si la nouvelle version y figure :

```bash
T3_VERSION=0.1.19 ./install.sh
```

Si elle n'y est pas encore, repasse sur l'interface d'origine (voir ci-dessous) en attendant la mise à jour de Mamie. Tu peux aussi ouvrir une *issue* pour la demander.

**Désinstaller :** dans T3 Code, **Présentation → Rétablir l'interface intégrée** (*View → Restore Bundled Frontend*), puis supprime le dossier :

```bash
rm -rf ~/.mamie-t3code
```

---

## Questions fréquentes

**Mamie envoie-t-elle des données quelque part ?**
Non. Tout se passe dans T3 Code, sur ta machine. Les compteurs sont enregistrés uniquement dans le stockage local de l'interface. Mamie ne fait aucun appel réseau et n'a pas de son.

**Elle me gêne, je peux la faire taire ?**
Clique sur **Pause** : elle dort 30 minutes. Elle se cache aussi toute seule quand tu glisses-déposes des fils, et quand la barre latérale est réduite.

**Pourquoi un patch plutôt qu'un vrai plugin ?**
T3 Code ne propose pas encore d'API de plugins. Le patch ajoute quatre fichiers (Mamie, ses sprites, son moteur et sa feuille de style). Il modifie aussi une trentaine de lignes de la barre latérale pour la faire apparaître.

**Je peux l'utiliser avec d'autres personnalisations de T3 Code ?**
T3 Code ne charge qu'une seule interface personnalisée à la fois. Si tu en utilises déjà une, il faut combiner les patches toi-même.

---

## Licence

[MIT](LICENSE). Mamie, ses sprites et ses phrases sont libres de réutilisation.

Projet indépendant, non affilié à T3 Code ni à ses auteurs. T3 Code est distribué sous sa propre licence par ses auteurs.
