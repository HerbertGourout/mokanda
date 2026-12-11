# SPEC-001 — Environnement Python et vérifications locales

**Statut** — Essai 4A terminé. Python 3.12 retenu par le mainteneur. Outillage 4B relu et contrôles applicables rejoués sur le commit `2373a1a`.

## Objectif et périmètre

Un nouveau contributeur peut préparer l’environnement de Mokanda, lancer les mêmes contrôles que Claude et Codex et comprendre comment reproduire un échec. Cette fiche détaille l’étape 4 du [plan de collaboration](../03_collaboration_claude_codex.md). Le cœur désigne le code Python commun à tous les profils de traitement et indépendant des lecteurs.

Les essais utilisent des pièces fictives sur **WSL2/Linux** comme première cible. La CI bloquante et les réglages GitHub relèvent des étapes 5 et 6. Les permissions et l’isolation des agents restent suivies à l’étape 2.

## 4A — Essai de compatibilité

L’essai a été réalisé sous WSL2/Linux x86_64 avec uv 0.13.6 et des pièces fictives, dans des environnements temporaires distincts. La préparation des dépendances a utilisé le réseau et un cache uv temporaire partagé. Codex a revérifié les verrous et rejoué le traitement dans un espace réseau isolé. Cette matrice peut être jointe à la demande de fusion.

| Outil et version | Système et architecture | Python | Résolution des dépendances | Import ou démarrage | Traitement fictif | Conditions et écarts |
| --- | --- | --- | --- | --- | --- | --- |
| Docling Office 2.158.0 | WSL2/Linux x86_64 | 3.12.3, Ubuntu | Réussie | Réussi | DOCX converti, texte attendu retrouvé hors ligne | Cible retenue pour 4B |
| Docling Office 2.158.0 | WSL2/Linux x86_64 | 3.13.9, Conda | Réussie | Réussi | DOCX converti, texte attendu retrouvé hors ligne | Version de comparaison |
| Tesseract 5.3.4, langue `fra` | WSL2/Linux x86_64 | Sans objet pour le binaire | Sans objet pour le binaire | Réussi, langue présente | Texte attendu reconnu sur une image hors ligne | Prérequis système pour le périmètre OCR |

L’installation du paquet Docling complet a été interrompue après résolution de dépendances CUDA. L’essai bureautique a utilisé `docling-slim[format-office]`. La lecture PDF reste à essayer séparément. Python 3.12 a été choisi comme première cible parce que l’interpréteur est fourni par Ubuntu sur le poste testé et a réussi l’essai. |

Pour chaque essai, préciser le résultat, la commande et le motif d’un échec ou d’une étape non exécutée. Relever les versions de Python et d’uv, l’état du cache et l’accès réseau utilisé. Commencer par ces deux outils. Toute autre bibliothèque essentielle au premier jalon est nommée dans le rapport avec son rôle.

- **Docling.** Distinguer une résolution réussie, un import réussi et la conversion effective d’un document fictif. Noter le format et les options utilisés. Une conversion dite hors ligne se vérifie après préparation des artefacts nécessaires et blocage du réseau pendant le traitement. Un essai avec réseau ne démontre que le fonctionnement dans ces conditions.
- **Tesseract.** Vérifier le démarrage du binaire, relever sa version et la disponibilité de la langue attendue, puis traiter une image fictive. Le rapport distingue le binaire et les fichiers de langue des dépendances Python verrouillées par uv.
- **Décision avant 4B.** Claude propose une version Python à partir des résultats et de la disponibilité des dépendances sur la cible. Le mainteneur valide cette version, la liste des contrôles requis en 4B et le traitement des éventuels écarts. Une preuve absente reste indiquée comme telle.

## 4B — Mise en place de l’outillage

Claude livre `.python-version`, `pyproject.toml`, `uv.lock`, la commande `scripts/verif.sh`, la configuration pre-commit et les instructions de prise en main. La version choisie doit être compatible avec `requires-python`. Séparer les outils de développement des dépendances d’exécution. Documenter les prérequis système, notamment la version minimale et les fichiers de langue de Tesseract si le parcours OCR en dépend.

### Modes et conditions d’activation

Déclarer la liste des contrôles, leur mode, leur condition d’activation et, pour les contrôles reportés, le jalon qui les rend requis. Une activation fait l’objet d’un changement visible en revue et le mainteneur valide son périmètre.

| Contrôle | Mode | Règle proposée |
| --- | --- | --- |
| Ruff, lint et format | `rapide` et `complet` | Actifs à la livraison de l’outillage. Un contrôle sans fichier applicable le signale. |
| Typage | `rapide` et `complet` | Nommer et justifier l’outil retenu, par exemple mypy. Activer le contrôle dès l’introduction du code du cœur à typer. |
| Tests unitaires | `rapide` et `complet` | Activer dès l’introduction du premier comportement fonctionnel qui exige une suite. Une collecte vide échoue lorsque cette suite est requise. |
| Cohérence du verrou et pre-commit sur tous les fichiers | `complet` | Actifs à la livraison de l’outillage. Utiliser `uv lock --check` et `uv run --locked pre-commit run --all-files`. Les hooks Ruff locaux, déclarés avec `repo: local`, appellent le Ruff verrouillé via `uv run --locked`. |
| Binaire Tesseract et langue | `complet` | Vérifier la présence, la version et la langue. Une absence est signalée comme non requise pour le périmètre Python seul, ou comme un échec dès que le parcours OCR fait partie du périmètre vérifié. |
| Intégration, bout en bout et couverture | `complet` | Indiquer le jalon qui active chaque contrôle. La couverture est d’abord mesurée. Son seuil est décidé séparément sur la base des résultats. |
| Scan de secrets et audit des dépendances | `complet` ou contrôles CI distincts | Documenter le périmètre et le moment d’activation dans l’étape CI. Identifier séparément les opérations qui nécessitent un accès réseau. |

| État affiché | Effet attendu sur le code de sortie |
| --- | --- |
| **Réussi** | Aucun effet négatif. |
| **En échec** | Code non nul si le contrôle est requis. |
| **Requis mais inexécutable** | Code non nul avec la cause, par exemple outil manquant ou collecte pytest vide (code 5). |
| **Reporté** | Aucun effet négatif. Afficher le motif et le jalon d’activation. |
| **Non applicable** | Aucun effet négatif. Expliquer pourquoi le contrôle ne concerne pas le périmètre choisi. |

Chaque échec indique le contrôle concerné, le résultat et la commande à relancer. Afficher le SHA et l’état propre ou modifié de la copie lorsqu’un commit existe. Le skill `/verif-increment` s’appuie sur cette commande.

## Critères d’acceptation de 4B

| ID | Critère | Preuve à fournir et à reproduire |
| --- | --- | --- |
| **C1** | Une installation Python est reproductible. | Dans un checkout propre du commit livré, sans `.venv` existant, relever le système, l’architecture, les versions et l’état du cache. Exécuter `uv lock --check`, puis `uv sync --locked`, et vérifier que `git diff --exit-code -- uv.lock` passe. Un essai avec cache vide peut compléter la preuve. |
| **C2** | Les modes appliquent le périmètre déclaré. | Exécuter `bash scripts/verif.sh rapide` et `bash scripts/verif.sh complet`. Vérifier les états affichés et les codes de sortie, dont l’absence de Tesseract dans le périmètre Python seul puis dans un périmètre où il est requis. |
| **C3** | Un défaut est détecté et compréhensible. | Dans une copie de vérification, introduire séparément un défaut de lint et un défaut de format. Ajouter un défaut de typage si ce contrôle est actif. Lorsqu’une suite de tests est requise, vérifier qu’une collecte vide échoue. Pour chaque cas, relever le message, la commande proposée et le code de sortie, puis vérifier le succès sur la copie propre. |
| **C4** | Le contrôle avant commit utilise les versions du projet. | Vérifier que les hooks locaux utilisent les outils verrouillés et réussir `uv run --locked pre-commit run --all-files` sur la copie propre. Si un hook Claude est conservé, documenter son déclencheur et tester un cas valide puis un cas invalide. Vérifier que l’échec est visible dans Claude Code. Mesurer la durée pour éclairer la décision de conserver le hook. |
| **C5** | Une autre personne peut reprendre la procédure. | Suivre le README. Les résultats préliminaires identifient l’état des fichiers de travail. Pour la revue finale, relever le SHA et l’état propre du checkout, puis consigner dans la demande de fusion les commandes et les résultats par critère. |

## Passage de relais

Après autorisation de 4A, Claude présente la matrice et sa recommandation. Après l’arbitrage du mainteneur, il réalise 4B et renseigne le [modèle de demande de fusion](../../.github/pull_request_template.md). Codex rejoue les contrôles applicables sur le commit livré dans une session indépendante et consigne son avis selon la [grille de revue](../grille_revue.md).
