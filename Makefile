# =============================================================================
# Makefile -- Build cross-platform untuk Template Laporan Magang SSMI IPB
# =============================================================================

SRC      := main.tex
INFOFILE := config/information.tex
BUILDDIR := build
DISTDIR  := dist
ROOTPDF  := main.pdf

EXTRACT_META := python3 -c "import re, pathlib, datetime; \
c = pathlib.Path('$(INFOFILE)').read_text(encoding='utf-8'); \
get = lambda k, d: (lambda m: re.sub(r'[^A-Za-z0-9_-]+', '_', m.group(1).strip()).strip('_') if m and '[' not in m.group(1) and ']' not in m.group(1) and m.group(1).strip() else d)(re.search(r'\\\\newcommand\{\\\\' + k + r'\}\{([^}]*)\}', c)); \
print('Laporan_Magang_' + get('ProgramStudiSingkat','SSMI') + '_' + get('NamaMahasiswa','Mahasiswa') + '_' + get('Tahun', str(datetime.date.today().year)))"

OUT_NAME := $(shell $(EXTRACT_META) 2>/dev/null || echo Laporan_Magang_SSMI_IPB)
TARGET   := $(DISTDIR)/$(OUT_NAME).pdf

.PHONY: all build lualatex clean distclean validate help

all: build

lualatex: build

build: $(TARGET)
	@cp -f "$(TARGET)" "$(ROOTPDF)"
	@echo "[OK] $(ROOTPDF)"

$(TARGET): $(SRC) $(INFOFILE) config/ipb-magang.sty config/hyphenation-id.tex refs/daftar-pustaka.bib $(wildcard preliminaries/*.tex chapters/*.tex backmatter/*.tex)
	@mkdir -p "$(BUILDDIR)" "$(DISTDIR)"
	@latexmk -lualatex -file-line-error -halt-on-error -interaction=nonstopmode \
		-output-directory="$(BUILDDIR)" -jobname=tmp "$(SRC)"
	@cp -f "$(BUILDDIR)/tmp.pdf" "$(TARGET)"
	@echo "[OK] $(TARGET)"

validate:
	@chktex -q -l .chktexrc -I "$(SRC)"
	@echo "[OK] ChkTeX validation passed"

clean:
	@rm -rf "$(BUILDDIR)"
	@rm -f *.aux *.log *.toc *.lof *.lot *.loa *.fls *.out *.bbl *.blg *.bcf *.run.xml *.fdb_latexmk *.synctex.gz

distclean: clean
	@rm -rf "$(DISTDIR)" "$(ROOTPDF)"

help:
	@echo "Target yang tersedia:"
	@echo "  make / make build   Bangun PDF dengan LuaLaTeX + Biber"
	@echo "  make clean          Hapus artefak build/"
	@echo "  make distclean      Hapus build/, dist/, dan main.pdf"
	@echo "  make validate       Validasi dengan chktex"
