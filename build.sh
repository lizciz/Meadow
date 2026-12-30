#!/bin/sh
# Builds dist/meadow.html: one self-contained page you can open directly.
set -eu
cd "$(dirname "$0")"
PATH="$HOME/.blood/bin:$PATH"
mkdir -p dist
blood build meadow.root -o dist/meadow.wasm --emit cdylib --target wasm32-unknown-unknown
{
  sed '/@WASM@/,$d' web/template.html
  printf 'const WASM = "%s";\n' "$(base64 -w0 dist/meadow.wasm)"
  sed '1,/@WASM@/d' web/template.html
} > dist/meadow.html
rm dist/meadow.wasm
echo "Open $(pwd)/dist/meadow.html"
