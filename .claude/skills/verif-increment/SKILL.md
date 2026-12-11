---
name: verif-increment
description: Rassemble les preuves de vérification d’un incrément de Mokanda avant sa revue indépendante.
disable-model-invocation: true
---
# Vérifier un incrément

Rassemblez les preuves sans modifier la livraison. Distinguez l’implémentation, les changements apportés aux tests et la revue indépendante.

1. **Identifier la livraison.** Notez la branche cible ou le commit de référence, le commit à examiner ou les différences dans les fichiers de travail, et la spécification approuvée. Signalez les changements non commités. Si une référence manque, indiquez-la et poursuivez les contrôles que vous pouvez justifier.
2. **Examiner les changements qui affectent les contrôles.** Comparez avec la base les tests, leurs données d’exemple, les résultats attendus, la configuration des tests, les hooks, les scripts de vérification et la CI. Signalez les tests supprimés, les assertions affaiblies, les nouveaux tests ignorés ou marqués en échec attendu, la réduction des tests sélectionnés et les valeurs d’exemple codées en dur dans le code de production. Demandez la raison du changement si celui-ci peut être légitime. Le diff final décrit l’état livré. Transmettez le commit exact à Codex pour qu’il puisse rejouer les contrôles approuvés dans un espace de travail propre et utiliser un cas fictif inédit si l’implémentation paraît trop ajustée aux exemples.
3. **Exécuter les contrôles applicables.** Utilisez `bash scripts/verif.sh complet`, avec `--ocr` si le parcours OCR fait partie du périmètre vérifié. Relevez l’état affiché de chaque contrôle et le code de sortie. Un contrôle reporté ou non applicable reste signalé comme tel. Pour chaque commande, notez son résultat et, selon le cas, les tests collectés, ignorés ou marqués en échec attendu. Signalez comme non vérifiés les contrôles non exécutés, les outils indisponibles et les suites requises mais absentes. Si un test échoue puis réussit, conservez les deux résultats et indiquez si la cause a été établie.
4. **Rattacher les preuves aux critères.** Pour chaque critère applicable, notez le scénario, l’assertion ou l’autre preuve observable, et le résultat. Vérifiez le comportement attendu et un contre-exemple pertinent lorsque le critère s’y prête. Pour un test de régression, comparez le comportement avant et après le correctif si cela est possible sans modifier la livraison. La couverture aide à repérer les lacunes. Lorsque les tests du cœur sont stables, envisagez un essai ciblé de tests de mutation pour évaluer la solidité des assertions.
5. **Vérifier les nouvelles dépendances.** Rapprochez les ajouts directs de la déclaration des dépendances et des versions résolues dans `uv.lock` lorsque ce fichier existe. Examinez aussi les ajouts indirects au fichier de verrouillage selon le périmètre de la livraison. Distinguez le nom d’import du nom de la distribution et vérifiez la source auprès du projet amont. Consignez séparément les licences du code et des poids des modèles. Si l’identité ou la provenance d’un paquet reste indéterminée, signalez le blocage avant installation ou fusion et indiquez les preuves manquantes.
6. **Demander une revue ciblée.** Faites appel à `revue-securite` si le sous-agent est disponible. Transmettez-lui le périmètre et les fichiers à examiner. Présentez ses constats et ses limites séparément des résultats des contrôles exécutés.

## Passage de relais

Indiquez la révision examinée, les résultats des commandes et une ligne par critère avec sa preuve et son état **démontré**, **échoué** ou **non vérifié**. Signalez les préoccupations sur l’intégrité des tests, les changements de dépendances et les points encore ouverts. Codex rend l’avis indépendant sur la livraison. Le mainteneur autorise la fusion.

Pour un essai fictif, une suite réussie sans assertion reliant un champ extrait à sa source laisse ce critère non vérifié. Un échec suivi d’une réussite doit figurer dans le rapport sous la forme de deux résultats.
