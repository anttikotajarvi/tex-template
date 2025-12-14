# Build the main PDF
pdf:
	latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build main.tex

# Clean build artifacts
clean:
	latexmk -C -outdir=build

.PHONY: pdf clean
