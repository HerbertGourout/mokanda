# Mokanda — Plan de développement

Ce plan décrit les étapes de développement de Mokanda, les résultats attendus et les vérifications à effectuer avant de passer au jalon suivant. Il s’appuie sur le [cadrage multiformat](01_cadrage_initial_ocr.md). Les outils cités seront comparés avant d’être retenus. Les besoins matériels et les seuils de qualité seront définis à partir des essais.

## 0. Prendre en main le projet

| Si vous voulez… | Commencez ici |
| --- | --- |
| Comprendre à qui sert Mokanda et ce qu’il produit | Lire le [cadrage](01_cadrage_initial_ocr.md), puis l’exemple en section 2. |
| Comprendre où ajouter un traitement ou un profil | Lire les responsabilités et contrats de la section 3, puis le catalogue de la section 4. |
| Préparer votre première contribution | Choisir avec le mainteneur une tâche de la section 7, lire sa spécification si elle existe, puis suivre le parcours de contribution de la section 9. |
| Évaluer un outil ou un modèle | Utiliser le protocole de la section 8 et joindre les mesures à la livraison. |

Le dépôt est en phase de conception. Les identifiants M0 à M5 désignent des jalons, et les identifiants comme M1.2 désignent des tâches vérifiables. Les commandes d’installation, les versions compatibles et le lancement de la démonstration seront documentés dans le README lors de la mise en place de l’environnement. Une première contribution peut porter sur un exemple fictif annoté, une spécification ou une comparaison reproductible d’outils.

## 1. Résultat attendu

Mokanda permet à une organisation de configurer puis d’exploiter une chaîne de lecture et d’extraction sur des documents numériques, des scans, des formulaires, des manuscrits, de l’audio et des données structurées. Elle peut vérifier chaque proposition dans son original, corriger les résultats, changer de moteur et adapter un modèle avec des données qu’elle contrôle.

**Quatre preuves déterminent la réussite du programme.**

1. Deux projets réutilisent la même chaîne par configuration et produisent un premier export vérifiable.
2. Un opérateur installe cette chaîne hors ligne, l’exécute sur CPU et remplace au moins un lecteur sans modifier le profil de traitement.
3. Une organisation adapte un modèle sur un corpus privé, compare les résultats, approuve une version et peut réactiver la précédente.
4. Une deuxième équipe, idéalement dans un contexte linguistique ou institutionnel différent, reprend la chaîne et documente les adaptations nécessaires.

Les profils fictifs **Courriers** et **Archives** constituent le premier test. Le Congo est proposé comme premier terrain d’essai si des partenaires et des corpus autorisés sont disponibles. Le recueil des vingt-cinq logigrammes Sentinel Defense (p. 14–30, 75–77 et 91–98) sert de référence pour la variété des pièces, les décisions à l’import, la relecture et le suivi des modèles. Ses objets métier relèvent du profil ou de l’application qui l’intégrerait.

### Termes utiles

- Un **profil de traitement** regroupe les réglages propres à un usage. Il indique quels documents traiter, quelles informations rechercher, comment les vérifier et comment les présenter dans l’export. Par exemple, le profil **Courriers** demande une référence, une date de réception et un objet. Il peut préciser que la date est obligatoire et qu’elle doit être signalée au relecteur si elle manque. Un **profil de déploiement** indique quels outils peuvent traiter les documents, sur quelles machines et avec quels accès réseau.
- Un **moteur** est l’outil qui réalise une tâche. Un **modèle** est l’élément entraîné qu’un moteur peut charger. Un **adaptateur logiciel** raccorde un outil à Mokanda. Un **adaptateur LoRA** contient des paramètres appris qui complètent un modèle existant.
- Un **contrat** décrit les données que deux composants s’échangent. Une **ancre** indique où retrouver une information dans son original, par exemple dans une zone surlignée, une cellule ou un intervalle audio.
- Un **corpus annoté** rassemble des documents ou des enregistrements accompagnés de résultats vérifiés. Un **lot de test réservé** contient des exemples gardés à part de l’entraînement et des réglages.
- Une **recette d’entraînement** regroupe les étapes et les réglages nécessaires pour adapter un modèle. Une **mesure de référence** indique les résultats obtenus avant un changement, sur un lot défini.

## 2. Parcours produit et livrables

| Fonction | Résultat observable |
| --- | --- |
| Import et contrôle des pièces | Original intact, identifiant stable, format détecté, inventaire du lot et décision motivée pour chaque pièce. Une pièce acceptée peut suivre la chaîne. Une pièce à compléter, isolée pour examen ou rejetée reste visible dans le bilan. |
| Lecture | Texte, structure, cellules, intervalles audio ou champs natifs. Chaque élément indique son origine et la précision de la référence. |
| Extraction | Champs configurables, valeur source, valeur normalisée éventuelle, propositions concurrentes et éléments à vérifier. |
| Relecture | File de relecture avec motif et champs prioritaires. Original et résultat consultables ensemble. Le relecteur peut valider, renvoyer en correction ou rejeter. Chaque décision garde l’auteur, la date, la révision concernée et le motif selon le profil. |
| Validation et export | Version identifiée, validation humaine et export JSON accompagné des références. CSV en complément pour les usages tabulaires. L’officialisation institutionnelle relève de l’application hôte. |
| Évaluation | Comparaison reproductible de lecteurs, extracteurs, profils et équipements sur des cas annotés. |
| Personnalisation | Édition de profil, référentiels privés, corpus annotés, recettes d’adaptation, comparaison, approbation et retour à une version antérieure. |

La commande locale et la vue de relecture sont des points d’entrée de référence. Une API ou une application hôte peut reprendre les mêmes contrats une fois le traitement local testé sur les deux profils.

### Exemple suivi · Un bordereau photographié

1. Un service courrier importe une photo fictive avec le profil **Courriers**. Mokanda conserve l’original, détecte le format et enregistre si la pièce peut être traitée ou demande une intervention.
2. Le profil de déploiement sélectionne un OCR disponible sur CPU. Le lecteur rend le texte et les zones qu’il a pu localiser. Le profil de traitement cherche la référence, la date de réception et l’objet selon ses règles.
3. Si la date reste ambiguë, la file de relecture explique pourquoi. L’opérateur ouvre la zone source, corrige la valeur et valide la révision. L’export conserve le lien vers la preuve et l’historique de correction.
4. Un développeur définit ensuite **Archives** avec une cote, une date et un intitulé. Il conserve le lecteur, la relecture et l’export communs. Pour comparer le moteur CPU à un autre lecteur, il change le profil de déploiement et rejoue les mêmes images annotées.
5. Si un type d’erreur persiste, l’équipe commence par vérifier la capture, la segmentation et les règles. On envisage un entraînement complémentaire lorsque des corrections autorisées et un test indépendant permettent d’en mesurer l’effet.

Cet exemple donne à chaque contribution un point de départ. Un nouvel OCR change l’étape de lecture. Un nouveau besoin métier se traduit d’abord par un profil. Une nouvelle recette d’apprentissage s’appuie sur les annotations sans changer la façon dont un résultat est relu et exporté.

## 3. Architecture proposée

### 3.1 Responsabilités

| Composant | Responsabilité et frontière |
| --- | --- |
| **Cœur Python** | Piloter le traitement des lots, contrôler les pièces, appliquer les profils, enregistrer les étapes et gérer la correction et l’export. |
| **Adaptateurs** | Raccorder un outil existant à Mokanda. Convertir ses résultats et ses erreurs au format commun. Indiquer ce que l’outil sait lire, sur quel matériel et avec quelle précision il permet de retrouver la source. |
| **Profil de traitement** | Déclarer champs, libellés, règles, normalisations, référentiels, priorités de relecture et exports. Valider le fichier avant de traiter un lot et indiquer les erreurs à leur emplacement. |
| **Profil de déploiement** | Fixer les moteurs admissibles, leur version, les ressources, les destinations réseau autorisées et le moteur de secours. Associer une exécution à la version de ce profil. |
| **Espace de projet** | Gérer originaux, dérivés, résultats, annotations et modèles privés suivant les droits et la durée de conservation applicables. |
| **Exécution et présentation** | La commande, l’écran de relecture et les processus de traitement utilisent les mêmes formats de données. Le traitement peut être réparti sur plusieurs serveurs. |

Le choix du format des fichiers de profil sera consigné dans une fiche de décision d’architecture (ADR). Un premier profil doit pouvoir exprimer les champs requis, les alias, les types, les règles de normalisation et les formats d’export. Les adaptateurs et les règles spécialisées restent développés côté code. Les profils chargés en production sont validés et versionnés.

**Substitution.** Un changement de moteur conserve le profil de traitement et la forme de sortie. Si une capacité disparaît, par exemple la géométrie des cellules, la sortie et la vue indiquent cette perte. Une page incompatible avec le moteur préféré peut être confiée à un moteur autorisé par le profil de déploiement. Chaque décision est enregistrée avec son motif.

### 3.2 Données échangées et règles à respecter

| Contrat | Informations minimales |
| --- | --- |
| **Source** | Identifiant stable, empreinte du contenu, type détecté, référence à l’original, métadonnées et état d’import. |
| **Décision à l’import** | Source et version examinées, décision, motif, date et acteur ou règle appliquée. Une pièce de remplacement garde un lien vers la précédente. L’urgence et la classification peuvent être configurées si le projet les utilise. |
| **Référence à la source (ancre)** | Identifiant de la source, type de repère et précision disponible. Page et zone, paragraphe, cellule, intervalle audio ou chemin d’un champ. Définir les unités, l’origine des coordonnées et leur transformation vers l’original. |
| **Résultat de lecture** | Blocs ou segments, ancres, moteur, modèle et versions, paramètres utiles, avertissements et éléments non lus. |
| **Proposition d’extraction** | Champ, valeur brute et normalisée, références, statut, motif d’incertitude si disponible, et autres propositions en cas de contradiction. |
| **Version du résultat (révision)** | Résultat de départ, changements, auteur, horodatage, statut de validation et version exportée. |
| **Exécution** | Identifiant de lot, versions de profils, moteurs et modèles, tentatives, états par pièce, erreurs et bilan. |
| **Fiche de suivi du modèle (manifeste)** | Modèle de départ, version ou empreinte, licence, recette, référence au corpus privé, résultats comparatifs, décision de mise en service et périmètre approuvé par profil, langue, type d’entrée et environnement. |

Les sorties distinguent valeur absente, valeur incertaine, valeur contradictoire et erreur de traitement. Un grand modèle de langage (LLM) doit citer des passages ou éléments que le lecteur a réellement trouvés, ou signaler l’absence de preuve. Les scores de confiance de deux outils peuvent avoir des échelles différentes. Les comparer sur les mêmes pièces annotées. Le profil peut imposer la relecture d’un champ critique même si le score est élevé. Une preuve absente ou une contradiction déclenche une tâche de relecture avec son motif. Les ancres moins précises restent utilisables au niveau effectivement disponible.

**Reprise.** Une tentative écrit son résultat de façon à rendre visibles uniquement les sorties complètes. La relance d’une tâche interrompue réutilise les résultats complets et conformes aux versions attendues. Un retraitement volontaire crée une nouvelle exécution. La validation humaine et l’export pointent vers une révision précise.

### 3.3 Niveaux de calcul

| Déploiement | Exécution prévue | Comment vérifier ce déploiement |
| --- | --- | --- |
| **Poste CPU hors ligne** | Lecture native, OCR imprimé, règles déclaratives, relecture et export. Audio léger en option après mesure. | Installation depuis des copies conservées des logiciels, des dépendances et des modèles, traitement sans réseau, mesure du temps et de la mémoire, reprise d’un lot interrompu. |
| **Poste ou serveur GPU** | OCR complexe, audio, LLM local, et adaptation d’un modèle existant selon compatibilité. | Même profil et mêmes contrats sur CPU et GPU. Mesure du gain et du coût, comportement en cas de mémoire insuffisante et références visibles dans la même vue. |
| **Serveur de grande capacité ou multi-GPU** | Exécution de lots en parallèle, traitement multi-projets, comparaison de modèles et entraînements plus importants. Prioriser la répartition des lots. Distribuer un modèle sur plusieurs GPU lorsque son besoin est démontré. | Charge mesurée, séparation des projets, quotas, annulation et reprise, exercice de restauration. |

Le profil de déploiement décide si une pièce peut quitter son poste. Aucun changement de moteur ou de destination ne doit transférer une source vers une infrastructure hors du périmètre autorisé. Vérifier le hors ligne sur les programmes enfants et les moteurs natifs en plus du code Python.

## 4. Outils à essayer et critères de sélection

Les alternatives peuvent différer par leur couverture ou leur coût. Une alternative supportée a été essayée avec le même profil, le même export et les mêmes contrôles de provenance. Un candidat de laboratoire reste identifié comme tel.

| Tâche | Référence proposée | Alternative ou comparateur |
| --- | --- | --- |
| Word et PDF numériques | Docling avec services distants désactivés | Unstructured sur les formats qui disposent d’ancres suffisantes |
| OCR imprimé | Tesseract sur CPU | PaddleOCR et docTR, selon ressources et précision des zones |
| PDF complexes et lecture visuelle | [GLM-OCR](https://huggingface.co/zai-org/GLM-OCR) et [Granite Docling v2](https://huggingface.co/ibm-granite/granite-docling-v2-2b) | Ajouter [PaddleOCR-VL-1.6](https://huggingface.co/PaddlePaddle/PaddleOCR-VL-1.6) pour les formulaires photographiés et les tableaux, avec son pipeline complet, puis le comparer à PaddleOCR classique. Garder [olmOCR-2-7B](https://huggingface.co/allenai/olmOCR-2-7B-1025) comme comparateur sur serveur. DeepSeek-OCR-2, dots.ocr, Unlimited-OCR, Marker et MinerU restent des options selon les erreurs observées. |
| Repérage dans une page scannée | Coordonnées retournées par les moteurs OCR de référence | Essayer [LightOnOCR-2-1B-bbox](https://huggingface.co/lightonai/LightOnOCR-2-1B-bbox). Sa fiche documente des coordonnées pour les images détectées. Vérifier séparément si sa sortie permet de retrouver les champs de texte et avec quelle précision. |
| Lecture de documents en langues africaines | [Soma-1X-lite](https://huggingface.co/AminiTech/Soma-1X-lite), à essayer en priorité sur le lingala et les documents comportant du texte manuscrit, des tampons ou des signatures | Comparer avec **OvisOCR3**, **Xiaomi-OCR-0** et les lecteurs de référence sur les mêmes pièces. Tester le kituba séparément si le pilote en reçoit. |
| Localiser les champs et lire les pages difficiles | [OvisOCR3](https://huggingface.co/ATH-MaaS/OvisOCR3) en JSON structuré pour comparer ses zones aux annotations. [Xiaomi-OCR-0](https://huggingface.co/xiaomi-research/Xiaomi-OCR-0) pour les formulaires photographiés et les tableaux | [MiniCPM-OCR-1.0](https://huggingface.co/openbmb/MiniCPM-OCR-1.0) pour les erreurs persistantes de conversion, notamment l’ordre de lecture et les tableaux. |
| Choisir le lecteur d’une page et contrôler le texte obtenu | Règles simples pour exploiter la couche texte du PDF et orienter les pages vers un lecteur | [ocr-decision-0.8b](https://huggingface.co/davanstrien/ocr-decision-0.8b) pour signaler avant lecture la rotation, les pages blanches, le manuscrit ou les tableaux, puis signaler après lecture les ajouts, répétitions et omissions possibles. |
| Tableaux et formulaires | Docling ou PaddleOCR selon support | Table Transformer associé à un lecteur, ou Surya selon la licence des poids |
| Saisies structurées | JSON validé par schéma | CSV avec schéma de colonnes et références aux cellules |
| Champs réguliers | Règles déclaratives | Extraction par schéma avec modèle local pour les variantes |
| Texte narratif | Mistral Small 3.2 à tester en local | gpt-oss-20b sur le même texte. Qwen3.8-27B pour comparer la lecture et l’extraction en une passe |
| Audio | Whisper large-v3-turbo avec faster-whisper | Qwen3-ASR comme famille indépendante. Africa Whisper pour évaluer l’adaptation linguistique. Voxtral en comparaison. |
| Alignement audio et tours de parole | Horodatage au segment du transcripteur | WhisperX pour le mot, pyannote si la séparation des locuteurs est nécessaire |
| Manuscrits | Kraken pour la lecture et l’adaptation, eScriptorium pour l’annotation | TrOCR sur lignes segmentées, Chandra OCR 2 en comparaison sur pages entières |
| Pièces jointes et métadonnées | Apache Tika et ExifTool selon format | Métadonnées natives du lecteur pour les formats couverts |
| Photos sans texte et localisation ciblée | Florence-2 | Gemma 4 ou Qwen pour des descriptions. YOLO et SAM si une tâche explicite exige détection ou segmentation. |
| PDF recherchable | OCRmyPDF comme export complémentaire | Original et résultat textuel exportés séparément si le profil accepte ce livrable |

**Comparateurs de laboratoire.** [OCRia-nano-1](https://huggingface.co/llamaindex/OCRia-nano-1) et [Indra OCR](https://huggingface.co/datalab-to/indra-ocr) sont des comparateurs CPU pour les mots localisés. [OXR-1.0](https://huggingface.co/SoMarkAI/OXR-1.0) sert à comparer la conversion de pages complexes. [OCRia-1](https://huggingface.co/llamaindex/OCRia-1) sert à comparer le repérage des champs. Vérifier les conditions de l’essai avant utilisation, notamment les clauses sur les produits concurrents pour OCRia. Leur inclusion dans un paquet distribué exige une vérification des droits applicables.

Avant de retenir un outil, relever versions, empreintes, origine, licences du code et des poids, conditions d’accès et de redistribution, dépendances, besoins réseau, accélérateurs supportés et procédure de remplacement. Garder les modèles à conditions particulières hors d’un paquet d’installation destiné à la redistribution tant que l’usage prévu n’a pas été vérifié.

## 5. Personnalisation et entraînement privé

### 5.1 Progression

1. **Régler le profil.** Ajuster les champs, les alias, les formats, les règles, les exports ou le moteur. Montrer la différence entre les résultats avant et après réglage.
2. **Ajouter un référentiel privé.** Importer des listes, variantes et exemples corrigés. Vérifier le comportement sur les valeurs inconnues et les homonymes. Permettre d’exporter le référentiel.
3. **Adapter un modèle existant.** Choisir une recette adaptée à la tâche. Kraken pour la reconnaissance manuscrite, PaddleOCR pour l’imprimé, Whisper pour la parole et adaptateurs de type LoRA pour les modèles compatibles. Comparer au modèle de départ sur un lot réservé aux tests.
4. **Entraîner à plus grande échelle.** Procéder lorsque les données et le gain attendu justifient le calcul. Répartir les ensembles par document, producteur, scripteur ou locuteur selon la tâche pour réduire les fuites entre entraînement et vérification.

### 5.2 Parcours à livrer

| Étape | Fonction utilisateur | Critère d’acceptation |
| --- | --- | --- |
| **Constituer** | Choisir les corrections et originaux autorisés pour un corpus privé. | Une correction ordinaire n’entre pas automatiquement dans un corpus d’apprentissage. Les sources et droits d’usage sont traçables. Un bilan des erreurs récurrentes aide à choisir entre une correction du référentiel, un ajustement de segmentation, un autre lecteur et un entraînement. |
| **Préparer** | Dédupliquer, vérifier les annotations, séparer entraînement, validation et test. | Un doublon ou groupe lié ne traverse pas les partitions définies. Les partitions sont versionnées avant la comparaison. |
| **Entraîner** | Sélectionner la méthode d’entraînement, le modèle de départ et la machine ou le serveur autorisé. Démarrer, suivre et annuler un travail. | Le manifeste permet de retrouver les versions, paramètres et jeux. Les données restent dans le périmètre autorisé. |
| **Comparer** | Afficher gains, régressions et coût, par sous-ensemble pertinent. | Le modèle de départ et le modèle adapté passent les mêmes tests sur des exemples réservés. Un échec de provenance est visible même si le champ est exact. |
| **Autoriser la mise en service** | Un responsable approuve et affecte le modèle à un profil. | L’entraînement terminé ne change aucun profil actif avant approbation. Le modèle est sélectionnable uniquement dans son périmètre approuvé. Les résultats passés restent liés à leurs versions. |
| **Revenir** | Réactiver une version antérieure et exporter corpus autorisé, annotations et configuration. | Le profil revient à l’ancienne version sur un lot de vérification sans perdre l’historique. |

L’espace d’entraînement sépare les jeux, poids et adaptateurs par organisation. Les journaux d’exécution évitent le contenu brut par défaut. Les données personnelles ou institutionnelles exigent des règles d’accès, de conservation, de transfert et de suppression décidées pour leur contexte. Si une donnée est retirée d’un corpus, déterminer quelles versions de modèle en dépendent et si elles doivent être retirées ou réentraînées. Une suppression de fichier ne retire pas à elle seule son influence d’un modèle déjà entraîné.

## 6. Adaptation aux contextes africains

Le premier partenaire et son corpus restent à identifier. On peut préparer les profils et un lot entièrement fictif pendant cette recherche.

| Chantier | Travail et preuve |
| --- | --- |
| **Co-conception** | Faire définir les cas utiles par les opérateurs, archivistes, équipes informatiques ou partenaires académiques. Relever les formats réellement reçus et les ressources disponibles. Faire valider les usages, annotations et règles de publication par le partenaire. |
| **Langues et écritures** | Commencer par celles que le pilote reçoit réellement. Pour un pilote congolais, mesurer le français et, s’ils figurent dans les usages, le lingala, le kituba et les alternances de langues. Ajouter d’autres langues, accents et écritures sur des données adaptées. Mesurer noms, chiffres, variantes orthographiques et erreurs par groupe de documents. |
| **Conditions matérielles** | Inclure scans dégradés, photos de téléphone, formulaires mixtes et interruptions. Mesurer le CPU et le GPU disponibles, le temps, la mémoire et l’effort de correction. Prévoir une installation en réseau intermittent ou isolé. |
| **Transfert d’usage** | Une deuxième équipe installe la chaîne et crée un profil. Relever le temps, les changements requis, ses besoins de formation et les dépendances qui bloquent la reprise. |
| **Contribution et diffusion** | Publier ce qui est autorisé, notamment profils fictifs, méthodes d’annotation, agrégats, recettes et compatibilités. Les originaux et jeux privés restent chez leurs opérateurs. Envisager des contributions régionales et des livrets d’installation adaptés aux partenaires. |

L’ambition est de documenter les conditions dans lesquelles un outil fonctionne pour un usage, une langue et du matériel précis. Un résultat sur un seul corpus ne permet pas de généraliser à d’autres pays. Cette approche s’inscrit dans les priorités de capacité locale et de diversité linguistique de l’Union africaine. [Stratégie continentale de l’IA](https://au.int/en/documents/20240809/continental-artificial-intelligence-strategy) · [Cadre de politique des données](https://www.au.int/en/documents/20220728/au-data-policy-framework) · [Projet AfriSpeech](https://github.com/AfriSpeech/africa-whisper)

## 7. Feuille de route et tâches de réalisation

Les identifiants ci-dessous servent aux spécifications de Codex et aux livraisons de Claude. Un jalon passe après démonstration et décision de l’utilisateur. Les tâches indépendantes à l’intérieur d’un jalon peuvent être revues séparément.

### M0 — Préparer les décisions et les cas fictifs

**Entrée** — Cadrage approuvé. Le chantier d’environnement Claude–Codex est repris séparément avant la réalisation technique.

| Tâche | Livraison et preuve |
| --- | --- |
| M0.1 | Spécifier les deux parcours Courriers et Archives, les champs attendus et les cas limites. Constituer un petit jeu fictif de Word ou PDF, imprimé photographié et JSON, avec valeurs et références annotées. Décrire par pièce le profil, le format, la langue ou l’écriture pertinente et le niveau de dégradation. Prévoir des cas où la valeur est présente, absente ou répétée à plusieurs endroits. |
| M0.2 | Définir les contrats de source, lecture, ancres, extraction et révision. Donner un exemple lisible pour chaque support du jalon 1. |
| M0.3 | Lire la documentation et essayer les outils existants sur quelques pièces fictives, de l’import jusqu’à l’export. Comparer notamment le périmètre d’Unstract avec l’assemblage Docling et OCR. Consigner ce qui peut être directement réutilisé. Figer la liste du premier essai avec sa date, les identifiants des modèles, les révisions des poids et les versions des moteurs. |
| M0.4 | Rédiger les ADR initiaux. Choisir la forme des profils, la stratégie de stockage local, le format d’export et les deux premiers adaptateurs. |

**Sortie** — Spécification relue par Claude, jeu fictif accepté et décisions d’architecture validées.

### M1 — Démontrer la chaîne CPU sur deux profils

| Tâche | Livraison et preuve |
| --- | --- |
| M1.1 | Importer par commande, contrôler les formats et conserver l’original. Enregistrer si la pièce est acceptée, à compléter, isolée pour examen ou rejetée, avec le motif. Tester qu’une pièce à compléter, isolée ou rejetée ne bloque pas le lot et qu’une nouvelle version reste liée à la précédente. |
| M1.2 | Brancher lecture native, OCR imprimé de référence et import JSON. Valider les résultats et ancres de ces trois parcours avec les mêmes contrats. |
| M1.3 | Charger et vérifier les profils puis produire les champs par règles déclaratives. Signaler les valeurs absentes et garder les conflits. Déclarer les champs critiques et vérifier qu’une preuve absente ou une contradiction oriente la valeur vers la relecture avec son motif. |
| M1.4 | Afficher la file de relecture, l’original et l’extraction. Tester une validation, un renvoi en correction et un rejet motivé. Exporter une révision validée en JSON et vérifier son lien vers la source. |
| M1.5 | Ajouter Archives à partir de la chaîne Courriers par configuration et exemples. Relever le temps jusqu’au premier export. |

**Sortie** — Deux profils traitent un format partagé sur CPU. Les modifications du second profil se limitent à sa configuration et à ses exemples. Une correction validée se retrouve dans l’export.

### M2 — Démontrer la substitution, le hors ligne et le GPU

| Tâche | Livraison et preuve |
| --- | --- |
| M2.1 | Ajouter le second OCR, idéalement PaddleOCR selon l’essai. Remplacer le moteur dans le profil de déploiement et conserver les mêmes champs, références exploitables et export. Publier les capacités qui diffèrent. Comparer les moteurs sur les mêmes pièces et distinguer transcription, ordre de lecture, tableaux et erreurs de provenance. Ventiler les résultats selon les dimensions présentes dans le lot. |
| M2.2 | Installer à partir d’copies conservées des logiciels, des dépendances et des modèles sur machine propre, traiter hors ligne et interdire un transfert non autorisé dans le scénario de test. |
| M2.3 | Ajouter l’état du lot et les reprises. Interrompre un traitement, le relancer et démontrer l’absence de doublons et de résultats partiels visibles. |
| M2.4 | Vérifier qu’un lecteur fonctionne sur GPU. Mesurer séparément le traitement sur CPU et sur GPU. Documenter versions, latences, mémoire et coût de correction. |
| M2.5 | Lire une pièce mixte avec des pages natives et des pages scannées. Tester les transformations des coordonnées vers l’original ainsi qu’un tableau simple. Distinguer la décision à l’import, le choix du lecteur par page et le contrôle après lecture. Comparer les règles simples à ocr-decision-0.8b sur la couche texte d’un PDF et sur des sorties OCR contenant des ajouts, des répétitions ou des omissions totales et partielles. Les écarts signalés vont en relecture. |
| M2.6 | Reconstituer une décision depuis un export. Retrouver l’original et son empreinte, la proposition du moteur, les corrections, le validateur et la révision réellement exportée. |

**Sortie** — Deux OCR comparés sur un même lot, installation hors ligne rejouée et profil GPU essayé avec succès sur une machine dont la configuration est documentée. Le dossier de preuve permet de reconstituer une décision à partir de l’export.

### M3 — Étendre formats et personnalisation sans entraînement

| Tâche | Livraison et preuve |
| --- | --- |
| M3.1 | Lire tableaux complexes et photos avec le traitement adapté. Conserver les annexes non lues et signaler leur statut. |
| M3.2 | Ajouter deux parcours audio comparables et des ancres temporelles. La vue ouvre le segment qui justifie un champ. Si le pilote comporte des échanges en plusieurs langues, annoter les passages alternés et publier les résultats séparément pour les enregistrements à une langue et les échanges multilingues. Relever les erreurs sur les noms et chiffres. |
| M3.3 | Ajouter une extraction narrative avec références. Comparer règles, lecture suivie d’extraction et multimodal en une passe sur les mêmes pièces. |
| M3.4 | Permettre l’import et l’export de référentiels privés, alias et exemples corrigés. Démontrer leur effet mesurable et le retour aux réglages antérieurs. Fournir un bilan des erreurs récurrentes par cause et documenter le choix entre référentiel, segmentation, changement de lecteur ou entraînement. |
| M3.5 | Exporter en CSV lorsque pertinent et garder une référence stable vers la révision et le résultat détaillé. |

**Sortie** — Les nouveaux parcours utilisent la relecture commune et indiquent les résultats mesurés et ce que permet un outil de secours.

### M4 — Livrer une première adaptation privée

| Tâche | Livraison et preuve |
| --- | --- |
| M4.1 | Intégrer le parcours manuscrit et préparer un corpus fictif ou approuvé. Versionner partitions et annotations avant la première comparaison. |
| M4.2 | Intégrer les étapes d’entraînement de Kraken. L’utilisateur lance l’adaptation, consulte les ressources utilisées et obtient une fiche de suivi du modèle. Tester une annulation ou un échec. |
| M4.3 | Comparer la base et la version adaptée, autoriser ou refuser la mise en service, puis revenir à la version antérieure sur un lot contrôlé. Tester qu’un modèle approuvé pour un profil, une langue et un type d’entrée ne peut être retenu automatiquement hors de ce périmètre. |
| M4.4 | Réutiliser le parcours d’adaptation pour une seconde tâche, audio ou OCR imprimé selon les données disponibles. Documenter ce qui se partage et ce qui reste propre à la recette. Si un modèle compatible est retenu, essayer une adaptation légère de type LoRA. Conserver séparément le modèle parent et l’adaptateur, puis mesurer qualité, provenance et coût sur le même lot de test que la base. |

**Sortie** — Démonstration du cycle complet sur données autorisées, avec une comparaison indépendante et preuve de retour arrière.

### M5 — Tester sur un serveur de grande capacité et en situation pilote

| Tâche | Livraison et preuve |
| --- | --- |
| M5.1 | Exécuter des lots en parallèle avec suivi, limites de ressources et processus séparés pour le traitement des documents et l’entraînement. Tester charge, arrêt d’un processus de traitement et reprise. |
| M5.2 | Vérifier avec deux projets distincts que chacun accède uniquement aux sources, annotations et modèles qu’il est autorisé à utiliser. Tester la restauration depuis sauvegarde et la portabilité des exports. |
| M5.3 | Rejouer le test de performance sur un serveur identifié. Ajouter l’inférence distribuée ou l’entraînement multi-GPU si les mesures justifient cette complexité. |
| M5.4 | Mener un pilote avec une équipe locale. Mesurer le temps réel de correction et les écarts par langue et format. Faire reprendre le socle par une seconde équipe lorsque disponible. |
| M5.5 | Préparer une livraison réinstallable avec inventaire des fichiers à installer et licences, documentation d’exploitation, profils fictifs et résultats publiables. |
| M5.6 | Si le pilote le demande, synchroniser pièces et corrections après reconnexion avec vérification d’intégrité et accusé de réception. Tester un renvoi après interruption et deux corrections concurrentes. Garder les deux révisions pour arbitrage. |
| M5.7 | Si le pilote le demande, éprouver l’escalade vers un second relecteur et restituer ses décisions. L’application hôte fournit les habilitations institutionnelles et les règles de diffusion. |
| M5.8 | Suivre les modèles en service. Déclencher une réévaluation après un changement important ou une dégradation observée. Tester la suspension ou le retrait d’une version et la réactivation d’un modèle autorisé. |

**Sortie** — L’équipe partenaire peut exploiter et reprendre la chaîne adaptée à ses contraintes. Les limites et les parcours encore expérimentaux figurent dans le bilan.

## 8. Vérification et décision de livraison

| Axe | Mesure et preuve |
| --- | --- |
| Lecture et transcription | CER ou WER lorsque pertinent, fidélité des chiffres et noms, ordre de lecture, tableaux ou segmentation selon le type. |
| Extraction | Valeurs exactes, absentes, erronées, inventées ou contradictoires. Résultats par champ et jeu annoté. |
| Provenance | Sur les champs attendus annotés, mesurer la part des valeurs exactes et la part des valeurs à la fois exactes et appuyées par une preuve correcte. Compter une valeur exacte associée au mauvais passage comme un échec de provenance. Compter séparément les propositions sur des champs absents. |
| Usage | Temps de mise en place d’un profil, temps de correction et de validation, comparaison avec une saisie manuelle de qualité finale comparable. |
| Matériel | Latence et débit sur les lots de référence, pic RAM et VRAM, taille des fichiers à installer, démarrage hors ligne et reprise après interruption. |
| Souveraineté | Réinstallation depuis des copies conservées des logiciels, des dépendances et des modèles, absence de transfert externe sur le scénario imposé, licences documentées et remplacement du moteur reproduit. |

Les tests unitaires couvrent schémas, règles, erreurs et références. Les tests d’intégration exercent les adaptateurs réels et leurs versions. Les tests de bout en bout empruntent la commande ou la vue de référence sur les deux profils fictifs. Les comparaisons entre modèles utilisent un lot figé et des ressources décrites. Mesurer une ligne de base avant de proposer les seuils de qualité ou de temps. Les premiers contrôles bloquants sont fonctionnels, notamment intégrité des originaux, traçabilité, validation humaine et absence de transfert non autorisé.

### Références d’évaluation et règles de comparaison

- **Champs et localisation.** Pour chaque cas annoté, fixer le niveau de précision attendu de la preuve. Une page entière peut suffire pour certains profils, tandis qu’un bordereau peut exiger une cellule ou une zone. Indiquer séparément la mesure de la valeur et celle du couple valeur–preuve. [DocILE](https://arxiv.org/abs/2302.05658)
- **Lecture de documents.** Comparer les moteurs sur les mêmes pièces, avec les mêmes annotations et des réglages consignés. Pour le lot de M2, prévoir une photocopie dégradée, un bordereau photographié au téléphone, un tableau avec des chiffres ou valeurs proches et, selon le profil, des noms propres ou plusieurs langues. Utiliser Tesseract comme référence CPU. Pour chaque candidat essayé, relever le matériel, la mémoire, les champs exacts, les champs reliés à la bonne zone et le temps de correction. Indiquer quand un moteur fournit seulement un repère à la page ou aucun repère exploitable. Rapporter séparément texte, ordre de lecture et structure des tableaux sur les sous-lots pertinents. Relier les écarts au coût de correction observé. [OmniDocBench](https://arxiv.org/abs/2412.07626) · [PureDocBench](https://arxiv.org/abs/2605.07492)
- **Premier essai des modèles de vision.** Comparer **OvisOCR3**, **Xiaomi-OCR-0** et **Soma-1X-lite** sur le même lot, avec **Tesseract** comme référence CPU et **PaddleOCR classique** comme référence pour les formulaires scannés. Inclure une même valeur répétée à plusieurs endroits pour vérifier que le lien ouvre la bonne zone. Sur les exemples en lingala, compter séparément les erreurs sur `ɛ` et `ɔ` et les erreurs sur les noms propres. Pour les modèles compacts, mesurer la faisabilité sur le poste CPU visé et consigner le temps par page, la mémoire et les différences de résultat avec l’exécution sur GPU lorsqu’elle est essayée.
- **Langues et écritures.** Publier les effectifs et les résultats par profil, langue ou écriture et qualité de source lorsque l’annotation le permet. Pour l’audio, indiquer si le lot porte sur un accent, une langue ou une alternance entre langues. Les corpus publiés inspirent le protocole. Les résultats d’un pilote reposent sur ses propres jeux autorisés. [GlotOCR Bench](https://arxiv.org/abs/2604.12978) · [AfriSpeech-MultiBench](https://arxiv.org/abs/2511.14255) · [AfriSwitch](https://arxiv.org/abs/2608.26434)
- **Adaptation privée.** Comparer le modèle adapté au modèle de base sur des pièces réservées. Conserver les écarts par sous-lot, le matériel, les ressources d’entraînement et les versions utilisées. Le premier parcours d’adaptation reste celui de Kraken. [LoRA](https://arxiv.org/abs/2106.09685)

## 9. Mode de livraison et entretien du plan

- **Codex** rédige la spécification de l’incrément, les contrats concernés, les critères numérotés et leurs preuves. Il reproduit les contrôles et rend un avis sur la révision examinée.
- **Claude** relit la spécification avant réalisation, relève les ambiguïtés et livre le code, les tests et la documentation technique. Sa livraison contient la révision, le tableau des preuves par critère, les commandes réellement exécutées, leurs résultats et les écarts.
- **L’utilisateur** valide les décisions structurantes, arbitre les désaccords et autorise la fusion. L’avis Codex consigné accompagne la PR ou la livraison locale.
- **À chaque jalon**, mettre à jour les décisions, mesures, dépendances, risques et tâches suivantes. Une modification de contrat ou de périmètre structurant passe par un ADR et un arbitrage.

Une livraison est prête lorsque les critères sont démontrés, les contrôles applicables sont passés, les risques bloquants sont résolus et la révision examinée est identifiée. Une preuve absente reste explicite. Aucune revue technique ne rend automatiquement officielle une sortie métier ou un nouveau modèle.

### Travailler à plusieurs

Les rôles Claude et Codex décrivent l’organisation de départ. Chaque livraison identifie son auteur, son relecteur et la personne qui décide de la fusion. Un développeur humain peut préparer une spécification, réaliser une tâche ou relire une livraison selon le rôle qui lui est confié. Les mêmes exigences de preuve s’appliquent aux contributions humaines et assistées.

| Étape | Ce qu’un nouveau contributeur fait | Ce que le relecteur doit retrouver |
| --- | --- | --- |
| **Choisir une tâche** | Lire le jalon et convenir du périmètre sur la tâche ou l’issue. Signaler les accès et données nécessaires. | Identifiant du jalon, responsable, objectif observable et dépendances. |
| **Clarifier la spécification** | Lire ou préparer la fiche dans `docs/specs/` une fois ce répertoire mis en place. Discuter les exemples, les erreurs à traiter et les critères avant de commencer. | Entrée de démonstration, résultat attendu, cas d’échec et preuve par critère. |
| **Réaliser** | Partir d’une branche courte. Ajouter ou modifier les exemples, tests et documents touchés dans la même livraison. Utiliser uniquement des exemples fictifs dans le dépôt. | Diff ciblé, configuration ou version des outils, possibilités de reproduire le résultat. |
| **Soumettre et corriger** | Ouvrir une demande de fusion (PR) avec l’identifiant de la tâche, les commandes réellement exécutées, leurs résultats et les limites observées. Répondre aux remarques et signaler les corrections apportées. | Révision examinée, tableau critère → preuve, avis de revue et points encore ouverts. |
| **Fusionner et transmettre** | Après votre accord ou celui d’un mainteneur que vous avez désigné, publier la livraison selon les règles de la forge. Mettre à jour la tâche, la documentation et les décisions concernées. | Une autre personne sait reprendre le travail depuis le dépôt et la PR. |

**Choisir le bon point d’extension.** Pour ajouter un profil, fournir sa configuration, des exemples fictifs et une preuve que la chaîne commune les traite. Pour ajouter un moteur, documenter sa licence, ses capacités et ses dépendances, puis comparer ses résultats à ceux du lecteur de référence sur le même lot. Pour modifier un contrat partagé, expliquer l’effet sur les profils, les adaptateurs et les exports existants, puis soumettre l’arbitrage avant réalisation.

**Répartir le travail.** Une fois les contrats validés, des contributeurs différents peuvent avancer sur des lecteurs et des profils distincts. Les changements sur un contrat commun sont discutés avec les personnes qui en dépendent. Les travaux en cours et leurs dépendances sont suivis par identifiant de tâche pour limiter les doublons.

## 10. Décisions et risques à suivre

| Sujet | Déclencheur et arbitrage |
| --- | --- |
| Configurations et compatibilité | Avant M1, choisir le format déclaratif, les règles de versionnement et le niveau de stabilité des contrats. |
| Ressources disponibles | Au démarrage, relever CPU, RAM et GPU accessibles. Ajuster les essais de modèles aux ressources réellement disponibles. |
| Données et droits | Avant chaque pilote ou entraînement réel, identifier l’opérateur autorisé, les droits d’usage, de transfert, de conservation et de publication. |
| Licences et réseau | Avant mise en service ou redistribution, vérifier séparément code, poids et modèles dérivés. Les services tiers et les fichiers temporaires entrent dans la vérification hors ligne. |
| Qualité linguistique | Relever erreurs sur langues et contextes d’usage avant de choisir un outil. Conserver la possibilité de corriger le profil et de refaire les essais. |
| Périmètre du développement | Mesurer ce qu’apportent les outils existants. Un adaptateur ou une fonction commune se justifie par un besoin démontré dans le parcours ou par la réutilisation entre projets. |
| Dépôt et environnement | Forge déclarée par l’utilisateur, [HerbertGourout/mokanda](https://github.com/HerbertGourout/mokanda). Raccordement du dépôt local, permissions, hooks et CI à traiter dans le chantier Claude–Codex, avec validation dédiée. |

**Première décision proposée** — Valider l’ordre M0 à M5 et les preuves de sortie, puis préparer les spécifications de M0. L’installation de l’environnement d’équipe fait l’objet de son propre jalon et de sa propre validation.
