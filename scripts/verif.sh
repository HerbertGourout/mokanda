#!/usr/bin/env bash
# Commande commune de vérification : bash scripts/verif.sh rapide|complet [--ocr]
#
# États : Réussi, En échec, Requis mais inexécutable, Reporté, Non applicable.
# Code de sortie non nul si un contrôle est en échec ou requis mais inexécutable.
# Tesseract est exigé avec --ocr ou MOKANDA_VERIF_OCR=1 (langue : MOKANDA_OCR_LANG,
# « fra » par défaut, plusieurs langues séparées par « + » ; version minimale
# facultative : MOKANDA_TESSERACT_MIN, par exemple « 5.0 »).

set -u

# Activation des contrôles reportés : passer à 1 dans le changement qui introduit
# le code correspondant, pour que l’activation soit visible en revue.
TYPAGE_ACTIF=0  # Jalon M1 : premier code du cœur à typer.
TESTS_ACTIFS=0  # Jalon M1 : premier comportement fonctionnel qui exige une suite.

usage() {
  echo "Usage : bash scripts/verif.sh rapide|complet [--ocr]" >&2
  exit 2
}

[ $# -ge 1 ] || usage
MODE=$1
shift
case "$MODE" in rapide | complet) ;; *) usage ;; esac

OCR_REQUIS=${MOKANDA_VERIF_OCR:-0}
for arg in "$@"; do
  case "$arg" in
    --ocr) OCR_REQUIS=1 ;;
    *) usage ;;
  esac
done
if [ "$MODE" = rapide ] && [ "$OCR_REQUIS" = 1 ]; then
  echo "L’option --ocr concerne uniquement le mode complet." >&2
  exit 2
fi

cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 2

RESUME=()
ECHECS=0

noter() { # état, contrôle, détail
  RESUME+=("$1|$2|$3")
  printf '[%s] %s — %s\n' "$1" "$2" "$3"
  case "$1" in "En échec" | "Requis mais inexécutable") ECHECS=$((ECHECS + 1)) ;; esac
}

# Exécute une commande ; affiche sa sortie et la commande à relancer en cas d’échec.
lancer() { # contrôle, état si code 5, commande...
  local controle=$1 code5=$2 sortie code
  shift 2
  if ! command -v "$1" > /dev/null 2>&1; then
    noter "Requis mais inexécutable" "$controle" "outil manquant : $1. Relancer : $*"
    return
  fi
  sortie=$("$@" 2>&1)
  code=$?
  if [ "$code" -eq 0 ]; then
    noter "Réussi" "$controle" "$*"
  else
    printf '%s\n' "$sortie" | sed 's/^/    /'
    if [ "$code" -eq 5 ] && [ "$code5" = vide ]; then
      noter "Requis mais inexécutable" "$controle" "aucun test collecté (code 5). Relancer : $*"
    else
      noter "En échec" "$controle" "code $code. Relancer : $*"
    fi
  fi
}

fichiers_python() {
  if git rev-parse --git-dir > /dev/null 2>&1; then
    git ls-files --cached --others --exclude-standard -- '*.py' '*.pyi'
  else
    find . -path ./.venv -prune -o \( -name '*.py' -o -name '*.pyi' \) -print
  fi
}

# --- Identification de la copie -------------------------------------------------
if git rev-parse --verify -q HEAD > /dev/null 2>&1; then
  if [ -z "$(git status --porcelain)" ]; then ETAT=propre; else ETAT=modifiée; fi
  echo "Révision : $(git rev-parse HEAD) (copie $ETAT)"
else
  echo "Révision : aucun commit (copie de travail)"
fi
echo "Mode : $MODE"

# --- Contrôles rapides ---------------------------------------------------------
if [ -z "$(fichiers_python)" ]; then
  noter "Non applicable" "Ruff lint" "aucun fichier Python à contrôler"
  noter "Non applicable" "Ruff format" "aucun fichier Python à contrôler"
else
  lancer "Ruff lint" erreur uv run --locked ruff check .
  lancer "Ruff format" erreur uv run --locked ruff format --check .
fi

if [ "$TYPAGE_ACTIF" = 1 ]; then
  lancer "Typage mypy" erreur uv run --locked mypy .
else
  noter "Reporté" "Typage mypy" "aucun code du cœur à typer, activation au jalon M1"
fi

if [ "$TESTS_ACTIFS" = 1 ]; then
  lancer "Tests unitaires" vide uv run --locked pytest
else
  noter "Reporté" "Tests unitaires" "aucun comportement fonctionnel, activation au jalon M1"
fi

# --- Contrôles complets --------------------------------------------------------
if [ "$MODE" = complet ]; then
  lancer "Cohérence du verrou" erreur uv lock --check
  lancer "pre-commit sur tous les fichiers" erreur uv run --locked pre-commit run --all-files

  LANGUES=${MOKANDA_OCR_LANG:-fra}
  if [ "$OCR_REQUIS" = 1 ]; then
    if ! command -v tesseract > /dev/null 2>&1; then
      noter "Requis mais inexécutable" "Tesseract" "binaire absent du PATH, OCR exigé. Relancer : bash scripts/verif.sh complet --ocr"
    elif ! SORTIE=$(tesseract --version 2>&1) || [ -z "$SORTIE" ]; then
      noter "Requis mais inexécutable" "Tesseract" "le binaire ne démarre pas. Relancer : tesseract --version"
    elif ! LISTE=$(tesseract --list-langs 2>&1); then
      noter "Requis mais inexécutable" "Tesseract" "liste des langues illisible. Relancer : tesseract --list-langs"
    else
      VERSION=$(printf '%s\n' "$SORTIE" | head -n 1)
      MANQUANTES=""
      IFS='+' read -r -a DEMANDEES <<< "$LANGUES"
      for l in "${DEMANDEES[@]}"; do
        printf '%s\n' "$LISTE" | grep -Fxq "$l" || MANQUANTES="$MANQUANTES $l"
      done
      MIN=${MOKANDA_TESSERACT_MIN:-}
      NUM=$(printf '%s' "$VERSION" | grep -Eo '[0-9]+(\.[0-9]+)+' | head -n 1)
      if [ -n "$MANQUANTES" ]; then
        noter "En échec" "Tesseract" "$VERSION, langue absente :$MANQUANTES. Relancer : tesseract --list-langs"
      elif [ -n "$MIN" ] && [ "$(printf '%s\n%s\n' "$MIN" "$NUM" | sort -V | head -n 1)" != "$MIN" ]; then
        noter "En échec" "Tesseract" "$VERSION, version minimale $MIN requise. Relancer : bash scripts/verif.sh complet --ocr"
      else
        noter "Réussi" "Tesseract" "$VERSION, langue(s) $LANGUES"
      fi
    fi
  elif command -v tesseract > /dev/null 2>&1; then
    noter "Non applicable" "Tesseract" "OCR non exigé (périmètre Python seul), binaire présent, non vérifié. Utiliser --ocr"
  else
    noter "Non applicable" "Tesseract" "OCR non exigé (périmètre Python seul), binaire absent"
  fi

  noter "Reporté" "Intégration et bout en bout" "aucun parcours à tester, activation au jalon M1"
  noter "Reporté" "Couverture" "mesure dès les premiers tests, jalon M1 ; seuil décidé séparément"
  noter "Reporté" "Scan de secrets et audit des dépendances" "étape CI (étape 5), accès réseau à isoler"
fi

# --- Bilan ---------------------------------------------------------------------
echo
echo "Bilan ($MODE)"
for ligne in "${RESUME[@]}"; do
  IFS='|' read -r etat controle detail <<< "$ligne"
  printf '  %-26s %s\n' "[$etat]" "$controle"
done
if [ "$ECHECS" -gt 0 ]; then
  echo "Résultat : $ECHECS contrôle(s) en échec ou inexécutable(s)."
  exit 1
fi
echo "Résultat : aucun échec."
