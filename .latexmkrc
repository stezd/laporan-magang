# .latexmkrc -- Konfigurasi latexmk untuk CLI, TeX editor, dan LaTeX Workshop

ensure_path('TEXINPUTS', '.', './config', './preliminaries', './chapters', './backmatter', './resources');
ensure_path('BIBINPUTS', '.', './refs');

# Gunakan LuaLaTeX agar Times New Roman asli dan unicode-math bekerja sesuai PPTA IPB.
$pdf_mode = 4;
$pdflatex = 'lualatex -file-line-error -interaction=nonstopmode -synctex=1 %O %S';
$lualatex = 'lualatex -file-line-error -interaction=nonstopmode -synctex=1 %O %S';
$biber    = 'biber %O %B';
