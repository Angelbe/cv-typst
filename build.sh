#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
fi

CV_EMAIL="${CV_EMAIL:-}"
CV_PHONE="${CV_PHONE:-}"
CV_PHOTO="${CV_PHOTO:-}"
mkdir -p dist

compile_cv() {
  local lang="$1"
  local suffix="$2"
  typst compile --root . cv/main.typ "dist/Angel_Bernardo_Fullstack_CV_${suffix}.pdf" \
    --input "variant=fullstack-${lang}" \
    --input "email=${CV_EMAIL}" \
    --input "phone=${CV_PHONE}" \
    --input "photo=${CV_PHOTO}"
}

compile_letter() {
  local letter_data="$1"
  local output_name="$2"
  typst compile --root . cover-letter/main.typ "dist/${output_name}.pdf" \
    --input "data=${letter_data}" \
    --input "email=${CV_EMAIL}" \
    --input "phone=${CV_PHONE}" \
    --input "photo=${CV_PHOTO}"
}

if [[ $# -gt 1 ]]; then
  printf 'Usage: %s [path/to/cover-letter.yaml]\n' "$0" >&2
  exit 2
fi

compile_cv en EN
compile_cv es ES

if [[ $# -eq 1 ]]; then
  letter_data="$1"
  letter_name="$(basename "$letter_data" .yaml)"
  if [[ "$letter_data" == cover-letter/* ]]; then
    letter_data="${letter_data#cover-letter/}"
  fi
  compile_letter "$letter_data" "Angel_Bernardo_Cover_Letter_${letter_name}"
else
  compile_letter "data/base-en.yaml" "Angel_Bernardo_Cover_Letter_EN"
  compile_letter "data/base-es.yaml" "Angel_Bernardo_Cover_Letter_ES"
fi