#!/usr/bin/env bash
# =====================================================================
#  install.sh — Installe tout le nécessaire pour compiler le template.
#  Usage :  ./install.sh
#  macOS  : via Homebrew (texlive + biber), AUCUN mot de passe requis.
#  Linux  : via apt / dnf / pacman (sudo requis pour ces gestionnaires).
# =====================================================================
set -euo pipefail

B='\033[1;34m'; G='\033[1;32m'; Y='\033[1;33m'; R='\033[1;31m'; N='\033[0m'
info(){ echo -e "${B}▶${N} $*"; }
ok(){ echo -e "${G}✓${N} $*"; }
warn(){ echo -e "${Y}!${N} $*"; }
die(){ echo -e "${R}✗ $*${N}" >&2; exit 1; }

need_lua=true   # le template utilise LuaLaTeX par défaut

install_macos() {
  info "Système : macOS"
  command -v brew >/dev/null 2>&1 || die "Homebrew requis (https://brew.sh)."
  ok "Homebrew présent"

  if ! command -v pdflatex >/dev/null 2>&1 && ! [ -x /opt/homebrew/bin/pdflatex ]; then
    info "Installation de TeX Live (Homebrew, sans sudo, gros téléchargement)…"
    brew install texlive
  else
    ok "TeX Live déjà présent"
  fi

  export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
  if ! command -v biber >/dev/null 2>&1; then
    info "Installation de biber…"
    brew install biber
  else
    ok "biber déjà présent"
  fi

  # latexindent (formatage `make fmt`) — embarque ses modules Perl
  if ! command -v latexindent >/dev/null 2>&1; then
    info "Installation de latexindent…"
    brew install latexindent || warn "latexindent non installé (formatage optionnel)."
  else
    ok "latexindent déjà présent"
  fi
}

install_linux() {
  info "Système : Linux"
  if command -v apt-get >/dev/null 2>&1; then
    info "Installation via apt (sudo)…"
    sudo apt-get update
    sudo apt-get install -y texlive-full biber latexmk
  elif command -v dnf >/dev/null 2>&1; then
    info "Installation via dnf (sudo)…"
    sudo dnf install -y texlive-scheme-full biber latexmk
  elif command -v pacman >/dev/null 2>&1; then
    info "Installation via pacman (sudo)…"
    sudo pacman -S --needed --noconfirm texlive-meta texlive-bin biber
  else
    die "Gestionnaire de paquets non reconnu. Installez TeX Live + biber manuellement."
  fi
}

case "$(uname -s)" in
  Darwin) install_macos ;;
  Linux)  install_linux ;;
  *)      die "OS non supporté : $(uname -s)." ;;
esac

# --- Vérifications ---
export PATH="/opt/homebrew/bin:/usr/local/bin:/Library/TeX/texbin:$PATH"
for tool in lualatex pdflatex biber latexmk; do
  command -v "$tool" >/dev/null 2>&1 && ok "$tool : $(command -v $tool)" || warn "$tool introuvable dans le PATH"
done

# --- Compilation de test ---
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if command -v latexmk >/dev/null 2>&1 && [ -f "$SCRIPT_DIR/main.tex" ]; then
  echo; info "Compilation de test (LuaLaTeX + biber)…"
  if ( cd "$SCRIPT_DIR" && latexmk -interaction=nonstopmode main.tex >/dev/null 2>&1 ); then
    ok "Compilation réussie → main.pdf"
    echo -e "${G}🎉 Tout fonctionne. Lancez 'make' pour recompiler.${N}"
  else
    warn "La compilation de test a échoué. Lancez 'make' pour voir les erreurs."
  fi
fi
