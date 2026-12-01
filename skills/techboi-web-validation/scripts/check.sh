#!/bin/sh
# Site checker for the techboi-web-validation skill. Run before every hand-in.
# Usage: sh scripts/check.sh path/to/project
# Exit code 0 = everything passed (six checks).

cd "${1:-.}" || exit 1
fail=0

echo "1. HTML validation (html-validate, W3C HTML standard rules)"
config="$(mktemp -d)/htmlvalidate.json"  # .json, or it is read as JavaScript
printf '{ "extends": ["html-validate:standard"] }' > "$config"  # a config file works in every 8.x; the --preset flag doesn't
if npx --yes html-validate@8 --config "$config" *.html; then
    echo "   ok"
else
    fail=1
fi

echo "2. Selectors that break when the markup moves (structural, id, element chains)"
if grep -nE ':(first|last|nth)-(child|of-type)|(^|[ ,(])(body|main|header|footer|section|article|nav|div|ul|p) *>|#[a-zA-Z][-a-zA-Z0-9_]* *[{,>]' styles/*.css \
    | grep -v 'reset.css' | grep -v 'allowed:'; then
    fail=1
else
    echo "   ok"
fi

echo "3. Desktop-first media queries (max-width; only the mobile menu panel may use width < 48rem)"
if grep -nE '@media[^{]*max-width' styles/*.css; then
    fail=1
else
    echo "   ok"
fi

echo "4. Images without alt"
if grep -no '<img[^>]*>' *.html | grep -v 'alt='; then
    fail=1
else
    echo "   ok"
fi

echo "5. Inline JavaScript (external defer files in scripts/ are fine)"
inline=$( { grep -noE ' on[a-z]+="|javascript:' *.html; grep -noE '<script[^>]*>' *.html | grep -v 'src='; } )  # each script tag checked on its own
if [ -n "$inline" ]; then
    echo "$inline"
    fail=1
else
    echo "   ok"
fi

echo "6. Motion (techboi-motion): transition: all, ease-in, hardcoded durations, tokens over 300ms"
motion=$( {
    grep -nE 'transition:[^;]*\ball\b|ease-in([^-]|$)' styles/*.css
    awk '{ s = $0; gsub(/var\([^)]*\)/, "", s) } s ~ /(transition|animation)[a-z-]*:[^;]*[0-9.]+m?s([^a-z]|$)/ { print FILENAME ":" FNR ":" $0 }' styles/*.css  # var(--x, 0s) fallbacks don't count
    awk 'match($0, /--dur[a-z-]*: *[0-9.]+m?s/) { v = substr($0, RSTART, RLENGTH); sub(/.*: */, "", v); ms = (v ~ /ms$/) ? v + 0 : v * 1000; if (ms > 300) print FILENAME ":" FNR ": token over 300ms: " $0 }' styles/*.css
} | grep -v 'reset.css' | grep -v 'allowed:' )
if [ -n "$motion" ]; then
    echo "$motion"
    fail=1
else
    echo "   ok"
fi

if [ "$fail" -eq 0 ]; then
    echo "All checks passed. Now do the manual checks in the techboi-web-validation skill."
else
    echo "Some checks failed: fix the lines listed above."
fi
exit $fail
