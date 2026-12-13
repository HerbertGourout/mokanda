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

## Troubleshoot verification failures

Use this section when `bash scripts/verif.sh` reports a failed check. The goal is to find the diagnostic, reproduce it locally and report the evidence a reviewer needs. Run the commands from the repository root, after `uv sync --locked`.

### Read the result

`scripts/verif.sh` prints one line per check, followed by a summary:

```text
[État] Nom du contrôle — détail
```

For a failed check, find:

- the **diagnostic**: the indented output printed above the check line;
- the **check name**: the text between `]` and `—`;
- the **`Relancer` command**: the text after `Relancer :` in the detail. Run it alone to reproduce the failure.

The exit status of the script is:

| Exit status | Meaning |
| --- | --- |
| `0` | No check is `En échec` or `Requis mais inexécutable`. |
| `1` | At least one check is `En échec` or `Requis mais inexécutable`. |
| `2` | Usage error, for example an unknown option or `--ocr` with `rapide`. No check runs. |

Each state has the following effect:

| State | Meaning | Effect on exit status |
| --- | --- | --- |
| `Réussi` | The check passed. | None. |
| `En échec` | The command ran and returned a non-zero code. | Exit status `1`. |
| `Requis mais inexécutable` | A required check could not run: the tool is missing from `PATH`, OCR is required but Tesseract is missing or unusable, or no test was collected once tests are enabled. | Exit status `1`. |
| `Reporté` | The check is deferred to a later milestone. | None. |
| `Non applicable` | The check does not apply to the current scope, for example OCR without `--ocr`. | None. |

### Example: Ruff F401 (fictional)

A contributor adds a scratch file `scratch_example.py` at the repository root. It contains an import that is never used:

```python
import json  # unused


def greet(name: str) -> str:
    return f"Hello, {name}"
```

The full check fails on the lint step. The output is abbreviated here; the exact wording depends on the Ruff version:

```console
$ bash scripts/verif.sh complet
    scratch_example.py:1:8: F401 [*] `json` imported but unused
    Found 1 error.
[En échec] Ruff lint — code 1. Relancer : uv run --locked ruff check .
...
Résultat : 1 contrôle(s) en échec ou inexécutable(s).
$ echo $?
1
```

The `Relancer` command is `uv run --locked ruff check .`. Run it alone to confirm the diagnostic, which is code `F401` (unused import):

```console
$ uv run --locked ruff check .
scratch_example.py:1:8: F401 [*] `json` imported but unused
```

Correct the file by removing the unused import line, or delete the scratch file if it was only for the test. Then run the targeted command and the full check again:

```console
$ uv run --locked ruff check .
All checks passed!
$ bash scripts/verif.sh complet
...
Résultat : aucun échec.
$ echo $?
0
```

Keep scratch files out of Git. Ruff also lints untracked Python files, so delete the scratch file before you commit.

### Report the evidence

A report in a pull request or review comment has five fields:

- **Révision**: the commit under test, as printed by the script (`Révision : …`);
- **Commande**: the command that was run;
- **Code de sortie**: the value of `echo $?` right after the command;
- **Diagnostic**: the relevant output line or lines;
- **Après correction**: the command that was rerun and its exit status.

Use the example above as a model:

```text
Révision : 0123456789abcdef0123456789abcdef01234567 (copie modifiée)
Commande : bash scripts/verif.sh complet
Code de sortie : 1
Diagnostic : scratch_example.py:1:8: F401 `json` imported but unused
Après correction : bash scripts/verif.sh complet, code de sortie 0
```

Before you post a report, remove absolute paths, private documents, personal data, tokens and environment values from the output.

## Intégration continue

Le workflow [`.github/workflows/ci.yml`](.github/workflows/ci.yml) s’exécute sur les pull requests vers `main` et sur les poussées sur `main`. Il comporte trois jobs aux noms stables :

- **Qualité** : `uv sync --locked`, puis `bash scripts/verif.sh complet`, sans Tesseract.
- **Secrets** : Gitleaks 8.30.1, téléchargé et vérifié par SHA256 avant exécution, scanne les fichiers et l’historique complet avec valeurs masquées.
- **Audit des dépendances** : pip-audit 2.10.1 examine le verrou exporté, sans réinstaller les dépendances.

Sur GitHub Actions, la préparation de l’environnement, le téléchargement de Gitleaks et la consultation des avis de sécurité utilisent le réseau. Les contrôles Python locaux peuvent être rejoués hors ligne une fois les outils installés.

## État du projet

Le projet est en phase de conception. Les outils et modèles du plan sont des candidats à évaluer. Les exemples partagés dans le dépôt seront fictifs. La licence du code de Mokanda reste à décider avant sa distribution.
