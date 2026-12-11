# Mokanda

![Vision de Mokanda : sources multiformats, lecture et extraction, vérification humaine et export, adaptation sur données locales, exécution sur CPU, GPU ou serveur.](docs/assets/mokanda-vision.png)

*Illustration de la vision du projet.*

Mokanda est un projet de framework de lecture et d’extraction multiformat. Il vise à assembler des outils existants pour produire des champs structurés depuis des documents, des images, de l’audio et des données saisies. Chaque valeur proposée doit pouvoir être vérifiée dans sa source, corrigée et exportée.

Le projet vise des usages dans plusieurs pays africains. Il prévoit des profils de traitement déclaratifs, une chaîne locale utilisable sur CPU, des traitements sur GPU ou serveur selon les besoins et l’adaptation de modèles sur des corpus privés autorisés. Les profils fictifs **Courriers** et **Archives** serviront à vérifier la réutilisation dès le premier jalon.

## Documentation

- [Cadrage du projet](docs/01_cadrage_initial_ocr.md)
- [Plan de développement et critères d’acceptation](docs/02_plan_developpement_mokanda.md)
- [Prendre en main le projet](docs/02_plan_developpement_mokanda.md#0-prendre-en-main-le-projet) · [Travailler à plusieurs](docs/02_plan_developpement_mokanda.md#travailler-à-plusieurs)

## Préparer l’environnement et lancer les contrôles

Cible actuelle : WSL2 ou Linux.

**Prérequis**

- [uv](https://docs.astral.sh/uv/) et Python 3.12 (`.python-version`, `requires-python = ">=3.12,<3.13"`). Pour utiliser l’interpréteur du système : `uv sync --locked --python /usr/bin/python3.12`.
- Tesseract, requis seulement pour le périmètre OCR, installé hors de Python avec ses fichiers de langue (la langue par défaut des contrôles est `fra`). Sous Debian ou Ubuntu : paquets `tesseract-ocr` et `tesseract-ocr-fra`. La version minimale reste à fixer par le mainteneur. Elle n’est contrôlée que si `MOKANDA_TESSERACT_MIN` est défini.
- Les traitements fonctionnent sans réseau. La première synchronisation des dépendances en demande, sauf si le cache d’uv les contient.

**Installer**

```bash
uv lock --check
uv sync --locked
```

Les outils de développement (Ruff, mypy, pytest, pre-commit) sont dans le groupe `dev` de `pyproject.toml`. Il n’y a pas encore de dépendance d’exécution.

**Contrôler**

```bash
bash scripts/verif.sh rapide                  # Ruff lint et format, puis typage et tests lorsqu’ils sont activés
bash scripts/verif.sh complet                 # rapide, verrou, pre-commit sur tous les fichiers, Tesseract
bash scripts/verif.sh complet --ocr           # exige le binaire Tesseract et la langue (MOKANDA_OCR_LANG)
```

Chaque contrôle affiche un état : **Réussi**, **En échec**, **Requis mais inexécutable** (code de sortie non nul, avec la cause), **Reporté** ou **Non applicable** (sans effet sur le code de sortie). Un échec indique la commande à relancer. Le contrôle Tesseract est non applicable sans `--ocr` ou `MOKANDA_VERIF_OCR=1`.

**Contrôles reportés.** Le typage (mypy, configuré dans `pyproject.toml`) et les tests (pytest) sont activés au jalon M1, dans le changement qui introduit le premier code du cœur : passer `TYPAGE_ACTIF` et `TESTS_ACTIFS` à 1 dans `scripts/verif.sh`. Ensuite, une collecte pytest vide échoue. Intégration, bout en bout et couverture suivent au jalon M1, le scan de secrets et l’audit des dépendances à l’étape CI.

**Avant commit.** `.pre-commit-config.yaml` déclare des hooks Ruff locaux qui appellent le Ruff verrouillé. Activation : `uv run --locked pre-commit install`. Les anciens hooks Claude de fin de tour et d’édition sont désactivés. `/verif-increment` s’appuie sur `scripts/verif.sh`.

## Intégration continue

Le workflow [`.github/workflows/ci.yml`](.github/workflows/ci.yml) s’exécute sur les pull requests vers `main` et sur les poussées sur `main`. Il comporte trois jobs aux noms stables :

- **Qualité** : `uv sync --locked`, puis `bash scripts/verif.sh complet`, sans Tesseract.
- **Secrets** : Gitleaks 8.30.1, téléchargé et vérifié par SHA256 avant exécution, scanne les fichiers et l’historique complet avec valeurs masquées.
- **Audit des dépendances** : pip-audit 2.10.1 examine le verrou exporté, sans réinstaller les dépendances.

Sur GitHub Actions, la préparation de l’environnement, le téléchargement de Gitleaks et la consultation des avis de sécurité utilisent le réseau. Les contrôles Python locaux peuvent être rejoués hors ligne une fois les outils installés.

## État du projet

Le projet est en phase de conception. Les outils et modèles du plan sont des candidats à évaluer. Les exemples partagés dans le dépôt seront fictifs. La licence du code de Mokanda reste à décider avant sa distribution.
