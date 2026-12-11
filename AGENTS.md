# Mokanda — Instructions communes

Mokanda assemble des outils de lecture et d’extraction multiformat. Le [cadrage](docs/01_cadrage_initial_ocr.md) définit le périmètre. Le [plan de développement](docs/02_plan_developpement_mokanda.md) détaille les tâches et leurs critères. Le [plan de collaboration](docs/03_collaboration_claude_codex.md) organise la réalisation et la revue.

## Rôles

- Codex rédige les spécifications et les propositions d’architecture. Il vérifie ensuite la livraison de Claude sur le commit examiné et indique les contrôles exécutés, leurs résultats et les limites de la revue.
- Claude relit la spécification avant réalisation, relève les ambiguïtés et propose des critères vérifiables. Après validation, il réalise le code, les tests et la documentation technique.
- Le mainteneur valide les décisions structurantes, arbitre les désaccords et autorise la fusion. Les contributeurs humains suivent le même protocole de livraison et de revue.

## Règles du projet

- Le cœur reste indépendant des profils de traitement et des moteurs particuliers. Les adaptateurs raccordent les outils au format commun.
- Une valeur extraite garde une référence à sa source et la précision disponible. Un humain valide une révision avant son officialisation.
- Utiliser des exemples fictifs dans le dépôt, les tests et les échanges avec les agents. Conserver documents réels, jeux privés et secrets dans les espaces autorisés.
- Les traitements de Mokanda fonctionnent sans réseau par défaut. Les téléchargements nécessaires à une installation ou les accès externes se traitent séparément.
- Écrire les documents et les messages de commit en français. Demander l’autorisation avant de commiter, pousser ou fusionner.
- Indiquer les vérifications réellement exécutées. Le plan de collaboration décrit les contrôles à mettre en place progressivement.
- Après chaque étape de configuration, fournir au mainteneur les liens vers tous les fichiers ajoutés ou modifiés, leur rôle et les vérifications effectuées. Indiquer explicitement si aucun fichier n’a changé.
