#!/usr/bin/env bash
# =====================================================================
#  install.sh — Installe tout le nécessaire pour compiler le template.
#  Usage :  ./install.sh
#  (vous demandera votre mot de passe : l'installation de TeX requiert sudo)
# =====================================================================
set -euo pipefail

BLUE='\033[1;34m'; GREEN='\033[1;32m'; YELLOW='\033[1;33m'; RED='\033[1;31m'; NC='\033[0m'
info()  { echo -e "${BLUE}▶${NC} $*"; }
ok()    { echo -e "${GREEN}✓${NC} $*"; }
warn()  { echo -e "${YELLOW}!${NC} $*"; }
die()   { echo -e "${RED}✗ $*${NC}" >&2; exit 1; }

# Paquets TeX Live nécessaires à ce template
TLMGR_PACKAGES="latexmk lm lm-math cm-super babel-french hyphen-french \
titlesec fancyhdr geometry listings pgf xcolor hyperref graphics tools \
infwarerr kvoptions etoolbox"

install_macos() {
  info "Système détecté : macOS"

  # 1) Homebrew
  if ! command -v brew >/dev/null 2>&1; then
    die "Homebrew est requis. Installez-le depuis https://brew.sh puis relancez."
  fi
  ok "Homebrew présent"

  # 2) BasicTeX
  if ! [ -x /Library/TeX/texbin/tlmgr ] && ! command -v tlmgr >/dev/null 2>&1; then
    info "Installation de BasicTeX (≈ 100 Mo, peut demander votre mot de passe)…"
    brew install --cask basictex
  else
    ok "TeX Live (BasicTeX) déjà installé"
  fi

  # Rendre les binaires TeX disponibles dans ce script
  export PATH="/Library/TeX/texbin:$PATH"
  command -v tlmgr >/dev/null 2>&1 || die "tlmgr introuvable après installation."

  # 3) Paquets
  info "Mise à jour de tlmgr…"
  sudo tlmgr update --self || warn "Échec de la mise à jour de tlmgr (on continue)."
  info "Installation des paquets LaTeX requis…"
  sudo tlmgr install $TLMGR_PACKAGES || warn "Certains paquets étaient déjà installés."

  ok "Dépendances LaTeX installées."
  echo
  warn "Astuce : ajoutez TeX à votre PATH de façon permanente si besoin :"
  echo '       echo '"'"'export PATH="/Library/TeX/texbin:$PATH"'"'"' >> ~/.zprofile'
}

install_linux() {
  info "Système détecté : Linux"
  if command -v apt-get >/dev/null 2>&1; then
    info "Installation via apt (sudo requis)…"
    sudo apt-get update
    sudo apt-get install -y texlive-latex-recommended texlive-latex-extra \
      texlive-fonts-recommended texlive-lang-french latexmk
  elif command -v dnf >/dev/null 2>&1; then
    info "Installation via dnf (sudo requis)…"
    sudo dnf install -y texlive-scheme-medium texlive-babel-french latexmk
  elif command -v pacman >/dev/null 2>&1; then
    info "Installation via pacman (sudo requis)…"
    sudo pacman -S --needed --noconfirm texlive-basic texlive-latex \
      texlive-latexextra texlive-fontsrecommended texlive-langfrench
  else
    die "Gestionnaire de paquets non reconnu. Installez TeX Live + latexmk manuellement."
  fi
  ok "Dépendances LaTeX installées."
}

# --- Détection de l'OS -------------------------------------------------
case "$(uname -s)" in
  Darwin) install_macos ;;
  Linux)  install_linux ;;
  *)      die "OS non supporté : $(uname -s). Installez TeX Live + latexmk manuellement." ;;
esac

# --- Test de compilation ----------------------------------------------
export PATH="/Library/TeX/texbin:$PATH"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if command -v latexmk >/dev/null 2>&1 && [ -f "$SCRIPT_DIR/main.tex" ]; then
  echo
  info "Compilation de test du template…"
  if ( cd "$SCRIPT_DIR" && latexmk -pdf -interaction=nonstopmode main.tex >/dev/null 2>&1 ); then
    ok "Compilation réussie → main.pdf"
    echo -e "${GREEN}🎉 Tout fonctionne ! Lancez 'make' pour recompiler.${NC}"
  else
    warn "La compilation de test a échoué. Lancez 'make' pour voir les erreurs détaillées."
  fi
fi
