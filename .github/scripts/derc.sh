#!/usr/bin/env bash
# Hazır quraşdırma faylını (qurasdirma-X.Y.Z budağı) yoxlayıb GitHub buraxılışı kimi dərc edir.
# Bundan sonra proqram olan kompüterlərdə "Yeni versiya var" bildirişi çıxır.
set -euo pipefail
v="${VERSIYA:-}"
if [ -z "$v" ]; then
  v=$(git ls-remote --heads origin 'refs/heads/qurasdirma-*' | sed 's#.*/qurasdirma-##' | sort -V | tail -n 1)
fi
[[ "$v" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || { echo "::error::Versiya düzgün deyil: məsələn 0.17.0 yazın"; exit 1; }
if gh release view "v$v" >/dev/null 2>&1; then echo "::error::$v artıq dərc olunub"; exit 1; fi
last=$(gh release list --exclude-drafts --exclude-pre-releases --limit 100 --json tagName --jq '.[].tagName' | sed 's/^v//' | sort -V | tail -n 1)
if [ -n "$last" ] && [ "$(printf '%s\n%s\n' "$last" "$v" | sort -V | tail -n 1)" != "$v" ]; then echo "::error::Dərc olunmuş $last bundan yenidir"; exit 1; fi

work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
git fetch -q --depth 1 origin "refs/heads/qurasdirma-$v" || { echo "::error::$v üçün quraşdırma faylı hələ qoyulmayıb"; exit 1; }
git archive FETCH_HEAD | tar -x -C "$work"
cd "$work"
exe="TopdanHesabdar-Setup-$v.exe"
cat $(ls hisse*.bin | sort -V) > "$exe"
# Proqram da endirəndən sonra eyni yoxlamanı aparır
want=$(sed -n 's/^sha512: //p' latest.yml)
got=$(openssl dgst -sha512 -binary "$exe" | base64 -w 0)
if [ -z "$want" ] || [ "$want" != "$got" ] || ! grep -qx "version: $v" latest.yml || ! grep -qx "path: $exe" latest.yml; then
  echo "::error::Fayl yoxlamadan keçmədi, dərc edilmədi"; exit 1
fi
gh release create "v$v" "$exe" "$exe.blockmap" latest.yml --repo "$GH_REPO" --target "$GITHUB_SHA" --title "$v" --notes-file qeydler.md --latest
echo "### Topdan Hesabdar $v dərc olundu" >> "$GITHUB_STEP_SUMMARY"
