# LaTeX Project Template

A cross-platform LaTeX starter you can clone and begin writing immediately. It includes sensible defaults for VS Code, latexmk-based builds, bibliography support, and a clean directory layout. The template is tested with both Ubuntu and Windows environments.

## Repository structure
- `main.tex`: Entry point for your document; update title, author, and sections.
- `sections/`: Place per-section content. Expand or reorganize as needed.
- `figures/`: Store images and diagrams. A placeholder path is referenced in `main.tex`.
- `references.bib`: Sample BibLaTeX file; add your references here.
- `.latexmkrc`: Configures latexmk output to `build/` and uses `biber` for BibLaTeX.
- `Makefile`: Convenience targets for building and cleaning (`make pdf`, `make clean`).
- `.vscode/`: Editor recommendations, settings, and tasks for VS Code users.

## Prerequisites
Install the following before building:

### Ubuntu (22.04+)
- TeX Live with latexmk and biber:
  ```bash
  sudo apt update
  sudo apt install -y texlive-full latexmk biber make
  ```
  > For a lighter install, use `texlive` plus `texlive-latex-extra` and add missing packages as needed.

### Windows 10/11
- A LaTeX distribution (pick one):
  - **MiKTeX** with on-the-fly package install enabled. Ensure `latexmk` and `biber` are installed via MiKTeX Console.
  - **TeX Live** for Windows with `perl` (included) and `biber`.
- Make sure the distribution's `bin` directory (with `pdflatex`, `latexmk`, and `biber`) is on your `PATH`.
- Optional: [Git for Windows](https://git-scm.com/downloads) and [Make for Windows](https://gnuwin32.sourceforge.net/packages/make.htm) if you want terminal builds. VS Code tasks work without Make.

### VS Code
- Install the recommended extensions when prompted, or manually install **LaTeX Workshop** (`James-Yu.latex-workshop`).
- The included settings enable on-save builds (`latexmk`) and open the PDF in a VS Code tab.

## Usage
1. Clone the template:
   ```bash
   git clone <your-fork-url> my-paper
   cd my-paper
   ```
2. Install prerequisites for your OS.
3. Open the folder in VS Code. Accept extension recommendations.
4. Start writing:
   - Update metadata in `main.tex`.
   - Edit or add files under `sections/`.
   - Add figures to `figures/` and reference them in `main.tex`.
   - Add citations to `references.bib` and use `\cite{key}`.
5. Build the PDF:
   - **VS Code**: `Ctrl+Shift+P` → **LaTeX Workshop: Build LaTeX project** (recipe `latexmk (pdf)`), or use the default build task (`Ctrl+Shift+B`).
   - **Terminal**: `make pdf` (or `latexmk -pdf -outdir=build main.tex`).
6. Clean build artifacts with `make clean` or the **Clean PDF build** task in VS Code.

## Customization tips
- Swap `pdflatex` for `xelatex` or `lualatex` by editing `.latexmkrc` and the VS Code tool args.
- Adjust build output location by changing `build` in `.latexmkrc`, `.vscode/settings.json`, and `Makefile`.
- Add class or package options in `main.tex` to match your publisher or institution guidelines.
- Use `.gitignore` to keep generated files out of version control.

## Troubleshooting
- **Missing packages**: Install them via your LaTeX distribution (MiKTeX Console or `tlmgr`/`apt`).
- **biber not found**: Ensure it is installed and on your `PATH`; BibLaTeX requires biber with the current configuration.
- **Stale builds**: Run the clean task to remove cached artifacts before rebuilding.
- **Windows path issues**: If VS Code cannot find `latexmk`, add the LaTeX `bin` directory to the PATH in your system environment variables and restart VS Code.
