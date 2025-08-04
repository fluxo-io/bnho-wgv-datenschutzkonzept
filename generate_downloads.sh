#!/bin/bash
set -e

mkdir -p docs/downloads

echo "Erstelle PDF…"
pandoc docs/datenschutzkonzept.md \
  -o docs/downloads/datenschutzkonzept.pdf \
  --from markdown --pdf-engine=weasyprint \
  --resource-path=docs

echo "Erstelle DOCX…"
pandoc docs/datenschutzkonzept.md \
  -o docs/downloads/datenschutzkonzept.docx \
  --from markdown \
  --resource-path=docs

echo "Fertig."
