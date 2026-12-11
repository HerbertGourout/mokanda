# Mokanda — Plan de collaboration et de vérification

**Statut** — Plan de travail. L’état des étapes et les validations restantes figurent en section 6.

Ce document explique comment préparer, réaliser, vérifier et fusionner une contribution à Mokanda. Il complète le [plan de développement](02_plan_developpement_mokanda.md). Un développeur qui rejoint le projet peut prendre en charge une tâche ou une revue avec le même protocole que les agents.

## 1. Responsabilités

| Rôle | Responsabilité | Résultat attendu |
| --- | --- | --- |
| **Mainteneur** | Valide le périmètre, autorise les travaux qui nécessitent un accès particulier, tranche les désaccords et décide de la fusion. | Décision consignée dans la demande de fusion ou la fiche de décision. |
| **Codex** | Rédige la spécification, identifie les contrats concernés et définit les preuves attendues. Relit ensuite la livraison et reproduit les contrôles sur le commit livré. | Spécification et avis de revue liés à une révision précise. Dans l’organisation actuelle, Codex laisse l’implémentation à Claude. |
| **Claude Code** | Relit la spécification avant réalisation, relève les ambiguïtés et propose des critères vérifiables. Réalise ensuite le code, les tests, la documentation technique et la configuration prévue. | Livraison accompagnée de résultats reproductibles. |
| **Nouveaux contributeurs** | Prennent une tâche ou une revue avec l’accord du mainteneur. Utilisent les mêmes commandes et critères. | Une contribution qu’un autre membre peut reprendre à partir du dépôt et de la demande de fusion. |

## 2. Déroulement d’une contribution

1. **Spécifier.** Codex prépare une fiche `docs/specs/NNN-titre.md` pour une tâche qui demande un arbitrage ou comporte plusieurs critères. Elle indique l’objectif utilisateur, le périmètre, les contraintes, les dépendances, les interfaces et formats affectés, les exemples fictifs, les cas d’échec et les critères numérotés.
2. **Relire avant de réaliser.** Claude indique ce qu’il comprend, les ambiguïtés et les critères difficiles à vérifier. Le mainteneur valide la spécification après discussion. Les décisions durables vont dans `docs/adr/`, avec le contexte, les options et les conséquences.
3. **Réaliser.** Travailler sur une branche courte, dédiée à une intention, par exemple `chore/environnement-agents`. Le code, les tests et la documentation associée arrivent dans la même livraison. Les commits utilisent un message en français, avec un préfixe simple comme `feat:`, `fix:`, `docs:` ou `chore:`.
4. **Livrer.** La demande de fusion (PR) indique la tâche, le commit à relire, le périmètre, une correspondance entre critères et preuves, les commandes réellement exécutées et leurs résultats. Elle relève aussi les contrôles non exécutés, les dépendances et licences ajoutées, et les écarts connus.
5. **Vérifier et décider.** Codex lit le diff et rejoue les contrôles. Chaque constat indique sa gravité, le fichier et la ligne si possible, le critère touché et la preuve. L’avis est **prêt**, **corrections requises** ou **vérification incomplète**. Si le commit change, les points touchés sont revérifiés. Le mainteneur décide de la fusion.
6. **Traiter les désaccords.** L’auteur et le relecteur exposent le désaccord, les faits reproductibles et les options. Le mainteneur décide. Une dérogation précise sa portée et, s’il y a lieu, une date de réexamen.

Une livraison est prête lorsque les critères sont démontrés, les contrôles applicables passent, les remarques bloquantes sont traitées, la documentation est à jour et l’avis porte sur le commit à fusionner.

## 3. Instructions et permissions des agents

| Élément | Proposition et preuve |
| --- | --- |
| **Instructions partagées** | Placer les règles communes dans `AGENTS.md`. Faire importer `@AGENTS.md` par `CLAUDE.md` et y garder les consignes propres à Claude. Dans les deux clients, ouvrir une nouvelle session et vérifier qu’elle retrouve le plan, son rôle et les règles de travail. [Claude Code — instructions et mémoire](https://code.claude.com/docs/en/memory) · [Codex — AGENTS.md](https://learn.chatgpt.com/docs/agent-configuration/agents-md) |
| **Permissions effectives** | Examiner les règles de `.claude/settings.json` et les permissions du client Codex. Vérifier les chemins protégés avec des fichiers factices et tester l’accès via le shell en plus des outils de lecture. Les règles Git d’exclusion et les filtres de commandes ne constituent pas une isolation. Pour une revue, utiliser la lecture seule et un espace de test séparé si les commandes doivent écrire. [Claude Code — bac à sable](https://code.claude.com/docs/en/sandboxing) · [Codex — permissions](https://learn.chatgpt.com/docs/agent-approvals-security) |
| **Hooks et sous-agent** | Aligner `/verif-increment` sur la commande commune. Conserver `revue-securite` comme aide facultative en lecture seule. Supprimer l’autocorrection après chaque édition. Si un hook de fin de tour apporte un retour utile, le limiter à un contrôle rapide et vérifier son comportement en cas d’échec. |
| **MCP** | Inventorier les serveurs et leurs droits sans afficher les jetons. La première livraison repose sur le dépôt et les commandes locales. Un nouveau serveur est étudié quand un besoin précis le justifie, avec les accès limités à cet usage. |

Les documents, identifiants, fichiers de configuration personnels et corpus privés restent dans les espaces autorisés. Le dépôt et les essais communs utilisent des exemples fictifs. L’exécution de Mokanda doit être vérifiable hors ligne. L’installation des dépendances et les audits externes sont des opérations distinctes.

### Point de départ pour les permissions

Relever les réglages réellement chargés par chaque client dans une nouvelle session. Tester d’abord les réglages de base sur des fichiers fictifs. Si un besoin reste sans réponse, proposer un réglage ciblé, expliquer son effet et refaire le test avant de l’ajouter à la configuration partagée. Les essais de dépannage restent en dehors de la procédure commune jusqu’à validation.

## 4. Une commande commune pour les contrôles

Claude prépare une commande versionnée, proposée sous `scripts/verif.sh`. Le README explique comment installer les outils et comment reproduire les contrôles. La commande indique les étapes passées, en échec ou non applicables au stade du projet. Dès qu’une suite est attendue, l’absence de tests exécutés est une erreur.

| Mode | Contrôles | Usage |
| --- | --- | --- |
| `rapide` | Lint et vérification de format Ruff, typage mypy et tests unitaires lorsqu’ils existent. | Développeur, retour de fin de tour s’il est activé, première vérification avant revue. |
| `complet` | Contrôles rapides, puis intégration, bout en bout, rapport de couverture, scan de secrets et audit des dépendances selon le périmètre disponible. | Livraison Claude, revue Codex et CI. Les vérifications nécessitant un réseau peuvent être exécutées dans un travail CI séparé et clairement indiqué. |

- **Installation reproductible.** Choisir la version Python après avoir essayé l’installation des premiers lecteurs. Verrouiller les dépendances dans `uv.lock`, séparer les outils de développement et les dépendances d’exécution, puis vérifier une installation propre avec `uv sync --locked`. Évaluer les dépendances optionnelles par moteur, pour permettre une installation du cœur sans les modèles lourds. Si deux ensembles de dépendances se contredisent, tester leur séparation avant de figer la structure. [uv — verrouillage](https://docs.astral.sh/uv/concepts/projects/sync/)
- **Avant commit.** `pre-commit` travaille sur les fichiers préparés avec des contrôles courts. Les essais longs et les téléchargements de modèles sont déclenchés séparément. La vérification finale utilise les versions du projet.
- **Tests du comportement attendu.** Vérifier les schémas, les erreurs, les références aux sources et les adaptateurs réels. Le test Courriers–Archives démontre qu’un deuxième profil de traitement fonctionne avec la même chaîne. Un contrôle de dépendances vérifie que le cœur n’importe aucun profil de traitement. Un second moteur est comparé via le même profil et le même format de sortie.
- **Hors ligne.** Évaluer `pytest-socket` ou un contrôle équivalent pour les appels Python. Un essai d’intégration bloquant le réseau à l’échelle du processus vérifie aussi le comportement des lecteurs natifs et des sous-processus. L’exécution doit signaler un composant qui tente de récupérer ses poids en cours de traitement. [pytest-socket](https://github.com/miketheman/pytest-socket)
- **Couverture.** Mesurer la couverture de branches du cœur quand les premiers tests existent. Le seuil proposé de 80 % sera discuté après la première mesure. Les cas critiques sont vérifiés par des tests explicites, notamment la perte de provenance, une entrée illisible et un échec en cours de lot.
- **Sécurité et dépendances.** Prévoir Gitleaks avec sorties masquées et `pip-audit` sur les dépendances verrouillées. Vérifier le scan de secrets avec une valeur factice. Documenter les versions, l’origine et les licences du code et des poids des modèles retenus. [Gitleaks](https://github.com/gitleaks/gitleaks) · [pip-audit](https://github.com/pypa/pip-audit)

## 5. GitHub et règles de fusion

Mokanda est hébergé dans le [dépôt GitHub privé HerbertGourout/mokanda](https://github.com/HerbertGourout/mokanda). Le mainteneur est le seul relecteur humain pour le moment.

- Préparer un modèle de PR et une CI avec des contrôles aux noms stables. Utiliser un jeton en lecture seule, épingler les actions à un commit et conserver des jeux fictifs dans la CI.
- Vérifier les protections disponibles sur l’offre GitHub du dépôt. Si elles sont disponibles, rendre les contrôles applicables obligatoires sur `main` après les avoir observés sur une PR. Démontrer qu’une PR en échec ne peut pas être fusionnée.
- Consigner l’avis Codex sur le commit examiné et l’autorisation du mainteneur dans la PR. L’exigence GitHub d’approbation par une autre personne pourra être activée lorsqu’un deuxième relecteur disposera des droits nécessaires. Si la forge ne permet pas de protection bloquante, consigner cette limite et appliquer la procédure de fusion de l’équipe. [GitHub — règles de dépôt](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-rulesets/about-rulesets) · [GitHub Actions — sécurité](https://docs.github.com/en/actions/reference/security/secure-use)

## 6. Étapes de mise en place et preuves

Les instructions communes et les réglages Claude de l’équipe sont présents dans le commit local `2373a1a`. Les contrôles 4B ont été rejoués sur ce commit. La matrice de l’essai 4A figure dans [SPEC-001](specs/001-environnement-python-et-verification.md).

L’étape 2 reste ouverte pour l’isolation du shell et du réseau de Claude et pour le masquage des fichiers dans le lancement habituel de Codex. Dans la configuration actuelle de Claude, une commande Python autorisée a pu lire un fichier témoin fictif sous `donnees/`. Les refus observés sur certaines commandes et sur l’outil de lecture ne couvrent donc pas ce cas. Le profil de revue expérimental a été testé en CLI sur des fichiers fictifs. Il reste facultatif et la grille de revue ne dépend pas de son script local.

Le [workflow de l’étape 5](../.github/workflows/ci.yml) a passé la validation de syntaxe et ses commandes ont été rejouées localement. La démonstration sur une demande de fusion GitHub reste à faire. Le contrôle réseau des tests du projet sera vérifié lorsqu’un parcours fonctionnel sera disponible.

| Étape | Travail à valider | Preuve |
| --- | --- | --- |
| **1. Rôles et instructions** | Préparer la branche et les instructions communes en tenant compte des fichiers locaux existants. | Claude et Codex ouvrent chacun une session neuve et identifient le même plan de référence, leurs rôles et les règles du dépôt. |
| **2. Permissions et accès** | Revoir la portée du shell, les chemins locaux, les réglages personnels et les MCP. | Contrôles en lecture et via le shell réussis sur des exemples factices pour les chemins autorisés et refusés. Les limitations observées sont consignées. |
| **3. Spécification et revue** | Relire la [première spécification](specs/001-environnement-python-et-verification.md), fixer les preuves et utiliser le [modèle de demande de fusion](../.github/pull_request_template.md) et la [grille de revue](grille_revue.md). | Une ambiguïté est résolue avant réalisation et le mainteneur dispose de critères qu’il peut lire et vérifier. |
| **4. Vérifications locales** | En 4A, Claude mène l’essai de compatibilité prévu par [SPEC-001](specs/001-environnement-python-et-verification.md). Le mainteneur arbitre avant 4B, où Claude prépare l’environnement verrouillé, la commande commune et les hooks retenus. | Matrice de compatibilité et décision sur Python, puis installation propre et contrôles rejoués par Codex, y compris les défauts volontaires. |
| **5. CI** | Claude raccorde les contrôles à GitHub Actions et Codex vérifie leur exécution. | Une PR de démonstration montre un échec puis une réussite après correction. |
| **6. Règles sur main** | Activer les protections disponibles avec l’accord du mainteneur. | Test de blocage en cas de contrôle rouge, ou constat explicite de la limite de l’offre. |
| **7. Répétition avant M0** | Faire passer une contribution d’outillage par le cycle complet. | Spécification, livraison, avis sur le commit exact et décision de fusion consultables au même endroit. |

Les équipes d’agents, nouveaux MCP, serveurs GPU permanents et déploiement automatique seront étudiés lorsqu’un besoin concret apparaîtra. Le premier objectif est qu’une personne nouvellement arrivée puisse comprendre une tâche, reproduire ses preuves et reprendre le travail.
