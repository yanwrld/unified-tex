#!/usr/bin/env bash
# Build study guides with pdflatex.
# Usage: build.sh [main.tex ...]     (no arguments: the three bundled example guides)
# Each main is compiled up to three times in its own folder; the PDF is left next to it.
# Prints one report line per guide. Any errors>0, overfull>1pt>0, overfull-vbox>0 or
# unresolved>0 is a defect to fix.
set -u
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SGDIR="$HERE/../assets/studyguide"; SGDIR="$(cd "$SGDIR" && pwd)"
SEP=":"
case "$(uname -s 2>/dev/null)" in MINGW*|MSYS*|CYGWIN*) SEP=";"; command -v cygpath >/dev/null && SGDIR="$(cygpath -m "$SGDIR")";; esac
export TEXINPUTS="$SGDIR//$SEP"   # trailing separator keeps the default search path
command -v pdflatex >/dev/null || { echo "pdflatex not found: install TeX Live or MiKTeX" >&2; exit 2; }

mains=("$@")
[ ${#mains[@]} -eq 0 ] && mains=("$HERE"/../assets/example/example-{concept,applied,survey}.tex)
status=0
for m in "${mains[@]}"; do
  [ -f "$m" ] || { echo "no such file: $m" >&2; status=1; continue; }
  dir="$(cd "$(dirname "$m")" && pwd)"; base="$(basename "$m" .tex)"; log="$dir/$base.log"
  ( cd "$dir" && for i in 1 2 3; do
      pdflatex -interaction=nonstopmode -halt-on-error "$base.tex" >/dev/null 2>&1
      [ $i -ge 2 ] && ! grep -q "Rerun to get" "$base.log" && break
    done )
  errs=$(grep -c '^!' "$log"); over=$(grep -Ec 'Overfull \\hbox \(([1-9][0-9]*\.|[1-9]\.)' "$log")
  overv=$(grep -c 'Overfull \\vbox' "$log")
  undef=$(grep -Ec 'undefined (references|citations)|Label\(s\) may have changed' "$log")
  printf '%-28s errors=%s overfull>1pt=%s overfull-vbox=%s unresolved=%s\n' "$base" "$errs" "$over" "$overv" "$undef"
  [ "$errs" -gt 0 ] && { grep -A4 '^!' "$log" | head -10; status=1; }
  [ "$over" -gt 0 ] || [ "$overv" -gt 0 ] || [ "$undef" -gt 0 ] && status=1
done
exit $status
