CRIF – Supplementary Materials
==============================

This package accompanies the revised manuscript (V2).

Contents
--------
CRIF_Supplementary_Materials.tex : editable LaTeX source.
CRIF_Supplementary_Materials.pdf : compiled seven-page supplement.
figures/ : five vector-PDF illustrations. For the two first-rank
           simulation figures, standard PDF fonts were embedded to make
           the Greek theta render consistently across PDF viewers.
           The numerical data and curve geometry were not changed.
data/    : six machine-readable CSV files supplied by the author,
           preserving their original precision and row counts.

To compile in MiKTeX, TeX Live, or another LaTeX installation:
1. Extract the entire ZIP, preserving its folders.
2. Open CRIF_Supplementary_Materials.tex in your LaTeX editor.
3. Run pdfLaTeX twice (or use latexmk). The supplied PDF was built with
   Tectonic (XeLaTeX) and checked visually.

The supplement is separate from the seven R Markdown analyses.
The source package is not a replacement for the CRIF-Index repository.
Before resubmission, update the repository with the final V2 notebooks,
figures, numerical outputs, processed inputs and reproduction instructions.
