# =====================================================================
#  .latexmkrc — Automatisation de la compilation
# ---------------------------------------------------------------------
#  Moteur par défaut : LuaLaTeX (typographie française complète + cleveref).
#  Gère biber automatiquement. bib2gls détecté si vous passez à ce backend.
# =====================================================================

# --- Moteur : LuaLaTeX (4). Pour pdfLaTeX : latexmk -pdf  (voir README).
$pdf_mode = 4;
$recorder = 1;

$lualatex = 'lualatex --interaction=nonstopmode --halt-on-error '
          . '--file-line-error --synctex=1 %O %S';
$pdflatex = 'pdflatex -interaction=nonstopmode -halt-on-error '
          . '-file-line-error -synctex=1 %O %S';

# --- Bibliographie : toujours biber (jamais bibtex) ---
$bibtex_use = 2;
$biber      = 'biber --validate-datamodel %O %S';

# Boucle jusqu'à stabilisation des références / glossaires
$max_repeat = 6;

# =====================================================================
#  bib2gls (glossaires-extra avec backend bib2gls — chemin avancé)
#  Inoffensif tant que vous utilisez la méthode « noidx » par défaut.
# =====================================================================
push @generated_exts, 'glstex', 'glg';
add_cus_dep('aux', 'glstex', 0, 'run_bib2gls');
sub run_bib2gls {
    my ($base, $path) = fileparse($_[0]);
    my @args = ('--group', '--tex-encoding', 'UTF-8', $base);
    unshift @args, '--silent' if $silent;
    print "Running bib2gls $base...\n";
    return system('bib2gls', @args);
}

# --- Nettoyage (`latexmk -c` / `-C`) ---
$clean_ext = 'bbl run.xml bcf glstex glg glo gls acn acr alg ist '
           . 'synctex.gz nav snm vrb fls fdb_latexmk lol loa %R-blx.bib';
