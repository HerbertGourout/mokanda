# Grille de revue Mokanda

Cette grille s’utilise en complément du [plan de collaboration](03_collaboration_claude_codex.md). Le relecteur ouvre une session neuve avec la spécification approuvée, la base de comparaison et le commit livré. Pour les contrôles à rejouer, il utilise une copie propre de ce commit. Les changements proposés aux fichiers d’instructions sont examinés à partir des règles approuvées.

## Contrôles à consigner

| Point de revue | Question à vérifier |
| --- | --- |
| **Périmètre** | Le diff correspond-il à la demande et au commit annoncé ? |
| **Preuves** | Chaque critère est-il associé à un résultat observable ? Qu’a reproduit le relecteur lui-même ? |
| **Tests** | Un contrôle a-t-il été affaibli, ignoré ou rendu dépendant d’un exemple ? Un cas fictif indépendant peut-il mettre en évidence une réponse codée en dur ? |
| **Dépendances et données** | Les nouvelles dépendances ont-elles une identité et une provenance établies ? Le périmètre examiné respecte-t-il les règles sur les données, le réseau et les secrets ? |
| **Configuration et documentation** | Les changements de permissions, de scripts, de hooks ou de CI ont-ils un effet expliqué ? Les instructions permettent-elles à un autre contributeur de reproduire les contrôles ? |

## Format de l’avis

- **Références** — spécification, commit de base, commit examiné et modèle réellement utilisé si la revue est assistée.
- **Résultats** — commandes rejouées, résultats et critères qui restent sans preuve. Distinguer les résultats reproduits de ceux rapportés par l’auteur.
- **Constats** — gravité, fichier et ligne si disponibles, comportement, preuve et correction ou contrôle attendu. Masquer les valeurs sensibles.
- **Avis** — **prêt** si les critères applicables sont démontrés et les constats bloquants résolus, **corrections requises** si un défaut bloquant est établi, ou **vérification incomplète** si des preuves nécessaires manquent.
- **Décision** — le mainteneur arbitre et autorise la fusion. Après modification du commit, le relecteur vérifie les points touchés.
