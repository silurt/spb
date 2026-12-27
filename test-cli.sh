#!/bin/bash
set -e

export NVM_DIR="$HOME/.nvm"

echo "Running tests for cli"
echo
echo

echo "Uninstalling spb globally..."
echo
npm uninstall -g @puresamari/spb

echo "Installing spb globally..."
echo
npm i -g

echo
echo
echo "Running manual file declaration test..."
echo

spb -o test-dist --files examples/hello-world/index.pug examples/hello-world/styles/header.css examples/hello-world/main.ts -c examples/hello-world.config.spb.json
grep -Fq 'href="/styles/header.css"' test-dist/index.html

echo
echo
echo "Running manual config file test..."
echo

spb -o test-dist -c examples/hello-world.config.spb.json

for page in test-dist/index.html test-dist/views/docs.html; do
  grep -Fq 'href="/styles.css"' "$page"
  grep -Fq 'href="/styles-scss.css"' "$page"
  grep -Fq 'src="/main.js"' "$page"
  grep -Fq 'src="/testjs.js"' "$page"
done
