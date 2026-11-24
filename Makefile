# Build of the CV PDF (Mac and Linux).
#   make        -> compiles (2 passes) and moves the PDF to the root; if it is not
#                  2 pages, asks before copying (no terminal: does not copy)
#   make text   -> prints the text extracted from the PDF (ATS check)
#   make clean  -> removes build/
#
# The .tex points to the Mac font path (Inter .ttf). On Linux the build compiles
# a copy in build/ with the system Inter (.otf, package fonts-inter); the .tex
# itself is never changed.

NAME        := curriculo-leandro-rocha-flutter
BUILD       := build
MAC_FONTS   := /Users/leandrorocha/Library/Fonts/
LINUX_FONTS := /usr/share/fonts/opentype/inter/
XELATEX     := xelatex -interaction=nonstopmode -file-line-error -halt-on-error -output-directory=$(BUILD)

ifeq ($(shell uname),Darwin)
SRC := $(NAME).tex
else
SRC := $(BUILD)/$(NAME).tex
endif

.PHONY: pdf text clean

pdf:
	@command -v xelatex > /dev/null || { echo 'ERRO: xelatex não encontrado. Mac: brew install --cask basictex | Ubuntu/Debian: sudo apt install texlive-xetex'; exit 1; }
	@mkdir -p $(BUILD)
ifneq ($(shell uname),Darwin)
	@test -f $(LINUX_FONTS)Inter-Regular.otf || { echo 'ERRO: fonte Inter não encontrada. Ubuntu/Debian: sudo apt install fonts-inter'; exit 1; }
	@sed -e 's#$(MAC_FONTS)#$(LINUX_FONTS)#' -e 's/\.ttf/.otf/g' $(NAME).tex > $(SRC)
endif
	@$(XELATEX) $(SRC) > /dev/null || { grep -E '^.*:[0-9]+: ' $(BUILD)/$(NAME).log; exit 1; }
	@$(XELATEX) $(SRC) > /dev/null || { grep -E '^.*:[0-9]+: ' $(BUILD)/$(NAME).log; exit 1; }
	@grep 'Output written' $(BUILD)/$(NAME).log
	@grep -q '(2 pages)' $(BUILD)/$(NAME).log || { \
	  printf 'ATENÇÃO: o PDF não tem 2 páginas. Copiar para a raiz mesmo assim? [s/N] '; \
	  { read ans < /dev/tty; } 2> /dev/null || { ans=n; echo; }; \
	  case "$$ans" in s|S) ;; *) echo 'Não copiado. O PDF ficou em $(BUILD)/.'; exit 1;; esac; }
	@mv -f $(BUILD)/$(NAME).pdf .
	@echo 'OK: $(NAME).pdf atualizado na raiz.'

text:
ifeq ($(shell uname),Darwin)
	@printf '%s\n' 'import Foundation' 'import PDFKit' \
	  'let d = PDFDocument(url: URL(fileURLWithPath: CommandLine.arguments[1]))!' \
	  'for i in 0..<d.pageCount { print("=== PAGINA \(i+1) ==="); print(d.page(at: i)?.string ?? "") }' \
	  > $(BUILD)/pdftxt.swift
	@swift $(BUILD)/pdftxt.swift $(NAME).pdf
else
	@command -v pdftotext > /dev/null || { echo 'ERRO: pdftotext não encontrado. Ubuntu/Debian: sudo apt install poppler-utils'; exit 1; }
	@pdftotext $(NAME).pdf -
endif

clean:
	rm -rf $(BUILD)
