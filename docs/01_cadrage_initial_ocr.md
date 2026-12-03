# Mokanda — Cadrage du framework de lecture et d’extraction multiformat

**Statut** — Proposition de cadrage révisée le 2 décembre 2026.

## 1. Objet du projet

Le projet vise à **assembler des outils open source existants pour créer rapidement des chaînes de lecture et d’extraction multiformat**. À partir de documents, d’images, d’enregistrements ou de données saisies, ces chaînes produisent des informations structurées que l’on peut vérifier dans les sources, corriger et exporter.

Le framework fournit une chaîne exécutable localement, un mécanisme de configuration par projet, une commande pour traiter et rejouer des lots, une vue légère de relecture et un banc d’essai. L’effort de développement porte sur le raccordement des composants, la conservation des références aux sources et les fonctions communes de vérification. La lecture de fichiers, l’OCR, la reconnaissance manuscrite et la transcription vocale s’appuient sur les outils existants.

Le projet est développé à titre personnel. Les profils fictifs **Courriers** et **Archives** servent à démontrer sa réutilisation dès le premier jalon. **Sentinel Defense est une illustration** de parcours et de formats plus variés. Ses champs métier, ses référentiels, ses habilitations, ses règles d’officialisation et ses contraintes de déploiement relèvent de son profil ou de l’application qui l’intégrerait. Le dépôt contient des exemples fictifs et des profils génériques de démonstration.

## 2. Parcours fonctionnel

| Étape | Comportement commun |
| --- | --- |
| **Collecter** | Importer un fichier, une saisie ou un lot. Regrouper plusieurs pièces dans un même dossier si nécessaire. Donner un identifiant à chaque source, conserver l’original intact et relever les métadonnées disponibles. |
| **Qualifier** | Identifier le type réel du contenu, contrôler sa lisibilité et sa complétude, et signaler les doublons exacts. Isoler les pièces en échec pour que le reste du lot continue. |
| **Lire** | Diriger chaque source vers un lecteur adapté. Un document mixte peut passer par plusieurs lecteurs selon ses pages ou ses zones. |
| **Extraire et normaliser** | Appliquer le profil du projet au résultat de lecture, proposer des valeurs et les relier aux sources. Garder la valeur lue et, le cas échéant, sa forme normalisée. |
| **Vérifier et corriger** | Présenter les champs et l’original côte à côte. Mettre en avant les valeurs incertaines, manquantes ou contradictoires. Conserver la proposition initiale et l’historique des corrections. |
| **Valider et exporter** | Faire valider une version par un humain. Exporter les données, leur statut et les références aux sources. La validation ou l’officialisation métier relève de l’application consommatrice. |

Les logigrammes Sentinel inspirent directement ces choix. La **collecte et la qualification** motivent les contrôles d’entrée, la **structuration** motive les parcours de lecture et l’aiguillage vers la correction, et la **validation** motive la présentation de l’original et l’historique des corrections. Un indicateur de confiance peut aider à prioriser la relecture. Une prévalidation proposée par le logiciel ne vaut pas validation humaine. *Recueil des logigrammes, p. 11–27*

Le mode déconnecté se traduit d’abord par une exécution locale avec les outils et modèles préinstallés, sans accès réseau par défaut. L’état d’un lot permet de reprendre après interruption sans dupliquer les résultats déjà terminés. La synchronisation entre postes et la transmission sécurisée sont des fonctions d’intégration à éprouver lorsqu’un projet les demande. *Recueil des logigrammes, p. 17–19*

## 3. Familles d’entrées et traitements

| Entrée | Traitement à assembler | Résultat et référence à la source |
| --- | --- | --- |
| **Documents numériques Word ou PDF** | Lire directement le texte et la structure. Appliquer l’OCR aux pages ou zones qui le nécessitent. | Paragraphes, sections et tableaux. Référence au paragraphe, à la page ou à la zone selon ce que permet le lecteur. |
| **Papier imprimé scanné ou photographié** | OCR et analyse de mise en page. Corriger la rotation ou la perspective si nécessaire. | Texte, ordre de lecture et position des passages dans l’image. |
| **Manuscrits, cahiers et registres** | Segmenter les pages en lignes, colonnes ou cases. Appliquer un outil de reconnaissance manuscrite adapté. | Transcription par ligne ou case et indication des zones à relire. |
| **Formulaires, bordereaux et tableaux** | Lire les champs et cellules directement ou par OCR selon le support. Reconstruire les associations entre libellés, valeurs, lignes et colonnes. | Paires champ–valeur, structure du tableau et références aux cellules ou zones. |
| **Messages audio** | Transcrire la parole avec horodatage. | Texte par segment et intervalle permettant de réécouter le passage. |
| **Photos et annexes** | Identifier le type de pièce, puis appliquer le traitement approprié. | Texte visible le cas échéant, métadonnées disponibles et référence à l’original. Si le traitement est indisponible, conserver la pièce et indiquer son statut. |
| **Saisie web ou mobile et données déjà structurées** | Valider le schéma, faire correspondre les champs et analyser le texte libre si le profil le demande. | Valeurs saisies, métadonnées de collecte et emplacement du champ original. |

Les six branches de structuration du recueil combinent différents niveaux de description. L’**imprimé** et le **manuscrit** désignent des modes de lecture. Un **formulaire** ou un **tableau** décrit la structure à retrouver. Une **photo** ou une **annexe** peut contenir du texte, un formulaire ou une image sans texte. L’**audio** et la **donnée déjà structurée** appellent leurs propres traitements. Un même PDF peut ainsi livrer du texte natif sur une page, une table scannée sur la suivante et une annotation manuscrite dans une zone. Cette diversité guide la configuration des lecteurs. Les types métier d’un projet guident l’extraction des champs. *Recueil des logigrammes, p. 20–23* · *Dossier Sentinel Defense, p. 8–9, 32, 37 et 43*

## 4. Données communes et configuration des projets

Le premier incrément documente trois éléments que tout lecteur et profil doivent pouvoir utiliser ensemble.

| Élément | Contenu minimal |
| --- | --- |
| **Source** | Identifiant stable, type détecté, métadonnées disponibles et référence à l’original. L’original est conservé dans l’espace de travail du projet. |
| **Résultat de lecture** | Blocs de texte, cellules, segments audio ou champs natifs. Pour chacun, une référence exploitable à l’original et l’outil qui l’a produit, avec sa version. |
| **Résultat d’extraction** | Nom du champ, valeur lue ou saisie, valeur normalisée si applicable, références aux éléments de lecture et statut de vérification. Conserver les propositions concurrentes lorsqu’il y a contradiction. |

Une référence peut désigner une page et une zone, un paragraphe Word, une cellule, un intervalle audio ou un chemin de champ. Si le lecteur ne fournit aucune position précise, le résultat indique la granularité disponible. La qualité de lecture d’une source et la fiabilité d’une valeur extraite sont évaluées séparément.

Un **profil** configure les entrées acceptées, les lecteurs à privilégier, les champs attendus, la correspondance avec les libellés des sources, les règles de normalisation et de validation, ainsi que l’export. Le socle Python exécute ces réglages. Il conserve la même commande de traitement, la même vue de relecture et les mêmes mécanismes de référence et de correction d’un projet à l’autre.

| Profil fictif | Exemples de champs | Démonstration |
| --- | --- | --- |
| **Courriers** | Référence, date de réception, objet | Retrouver la valeur dans la zone d’un bordereau photographié, le paragraphe d’une lettre ou le champ d’une saisie. |
| **Archives** | Cote, date du document, intitulé | Retrouver une cote sur une fiche photographiée et vérifier les champs extraits d’un inventaire numérique ou d’une saisie. |

## 5. Sélection et évaluation des composants

1. **Constituer de petits lots annotés**, avec des exemples simples et difficiles pour chaque traitement essayé. Les cas retenus au départ sont entièrement fictifs.
2. **Comparer des composants sur les mêmes pièces** et consigner les versions, les paramètres, les modèles et les ressources utilisés. Prévoir un lot de vérification distinct des exemples utilisés pour ajuster les réglages.
3. **Mesurer la lecture et l’extraction séparément.** Pour la lecture, utiliser le taux d’erreur caractères ou mots selon le parcours, et vérifier la qualité des références retournées. Pour l’extraction, mesurer les champs exacts, manquants et erronés, puis vérifier que leurs références permettent de les relire.
4. **Mesurer l’usage complet.** Relever le temps de traitement, les ressources consommées et le temps de correction. Comparer correction assistée et saisie manuelle sur des lots comparables avec les mêmes critères de qualité finale.
5. **Vérifier la réutilisation et l’exécution locale.** Noter le temps requis pour configurer un nouveau profil, vérifier le fonctionnement hors ligne avec les artefacts installés, et contrôler les licences du code et des modèles utilisés.

Les listes d’outils existantes servent à préparer le banc d’essai. Le choix et le remplacement d’un composant se décident sur des mesures, en tenant compte des formats réellement reçus par chaque projet. Les cibles métier présentées dans le dossier Sentinel sont des objectifs de faisabilité propres à ce cas d’application. Le benchmark commun fournit les mesures pour les examiner. *Inventaire des outils candidats* · *Dossier Sentinel Defense, p. 46–49*

## 6. Jalons et critères d’acceptation

| Jalon | Livrable et critères d’acceptation |
| --- | --- |
| **1. Assembler la chaîne et prouver sa réutilisation** | Une commande locale et une vue de relecture minimale traitent un imprimé photographié, un document numérique et une saisie structurée fictive. Les profils Courriers et Archives tournent tous les deux et partagent au moins un format d’entrée. L’ajout du deuxième profil se fait par configuration et exemples, sans changer le code de la chaîne commune. Sur le lot annoté, chaque champ proposé renvoie à sa source et chaque champ absent est visible. Une correction suivie d’une validation humaine se retrouve dans l’export. |
| **2. Comparer, fiabiliser et rendre l’installation reproductible** | Deux moteurs OCR sont comparés sur un même lot annoté. Les versions et paramètres sont enregistrés avec les résultats. Un tiers peut installer les dépendances et modèles documentés, puis exécuter la chaîne sans réseau. Il peut reprendre un lot interrompu et lire un bilan des pièces réussies ou en échec. |
| **3. Étendre la couverture multiformat** | Ajouter selon les besoins l’audio horodaté, le manuscrit, les tableaux complexes et les pièces mixtes. Chaque nouveau lecteur fournit un résultat commun, une référence vérifiable à la source et un bilan d’erreurs. Des cas inspirés de Sentinel, avec des données fictives, permettent d’éprouver cette diversité. |

Le **critère central** est le temps nécessaire pour produire le premier export vérifiable dans un nouveau projet. Le premier jalon mesure ce temps en configurant le deuxième profil et vérifie que le code commun reste identique. Un projet qui apporte un type d’entrée inédit peut nécessiter un nouveau raccordement à un outil existant. Ce raccordement doit ensuite être disponible pour les autres profils.

## 7. Périmètre du premier incrément et décisions ouvertes

Le premier incrément couvre l’installation locale, les trois parcours du premier jalon, le résultat commun, les deux profils fictifs, la relecture et l’export. Les autres lecteurs appartiennent à la trajectoire multiformat et sont ajoutés en fonction des premiers essais.

La capture mobile complète, la synchronisation entre postes, la gestion institutionnelle des accès et l’archivage réglementaire relèvent de l’application hôte ou d’une intégration ultérieure. Le format d’export initial proposé est le JSON, qui permet de conserver les références aux sources et l’historique. Les exports tabulaires ou métier peuvent être ajoutés selon les profils.

Les décisions à instruire sont le choix des premiers composants, leurs conditions d’installation et de redistribution, et la licence du code assemblé avant une éventuelle publication. Les volumes, performances cibles et besoins matériels seront précisés à partir des mesures. L’objectif du premier jalon est une démonstration intégrée, avec des dépendances sélectionnées et un résultat observable sur les deux profils.

## Références de travail

- *SENTINEL DEFENSE · Recueil des vingt-cinq logigrammes*, notamment collecte et transmission, qualification, mode déconnecté, structuration, validation et officialisation, p. 11–27.
- *Plateforme d’intelligence de défense*, familles d’entrées et corpus, p. 8–9, 32, 37 et 43, et validation technique, p. 46–49. Les documents de référence de cette section sont conservés hors dépôt.
- *Framework SENTINEL-OCR · Conception*, référence technique pour la chaîne de lecture et d’évaluation. La vue de relecture décrite dans le présent cadrage s’appuie sur les sorties du moteur et appartient à l’outil de démonstration.
- *Outils OCR pour SENTINEL-DEFENSE*, inventaire de candidats à évaluer.
