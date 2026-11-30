#!/usr/bin/env bash
# Install extensions for Cursor or Antigravity
#
# Cursor  — primary IDE for personal and work use
# Antigravity — secondary IDE for personal/front-end work
#
# Lists last synced 2026-11-30 from `cursor --list-extensions` and the
# extensions installed in Antigravity. PHP tooling (devsense.*) is left out on
# purpose.
#
# Usage:
#   ./code-extensions.sh cursor
#   ./code-extensions.sh antigravity

set -euo pipefail

case "${1:-}" in
  cursor)      CLI="cursor" ;;
  antigravity) CLI="antigravity" ;;
  *) echo "Usage: $0 cursor|antigravity" >&2; exit 1 ;;
esac

# Universal — installed on both IDEs
UNIVERSAL=(
  anthropic.claude-code
  bajdzis.vscode-database
  christian-kohler.npm-intellisense
  davidanson.vscode-markdownlint
  docker.docker
  gitlab.gitlab-workflow
  golang.go
  grafana.vscode-jsonnet
  hashicorp.hcl
  hashicorp.terraform
  ipedrazas.kubernetes-snippets
  mikestead.dotenv
  ms-azuretools.vscode-containers
  ms-azuretools.vscode-docker
  ms-python.debugpy
  ms-python.python
  ms-python.vscode-python-envs
  ms-toolsai.jupyter
  ms-toolsai.jupyter-renderers
  ms-toolsai.vscode-jupyter-cell-tags
  ms-toolsai.vscode-jupyter-slideshow
  ms-vscode.makefile-tools
  redhat.vscode-xml
  samuelcolvin.jinjahtml
  streetsidesoftware.code-spell-checker
  streetsidesoftware.code-spell-checker-cspell-bundled-dictionaries
  tamasfe.even-better-toml
  xadillax.viml
  yzhang.markdown-all-in-one
)

# Cursor-only — Cursor's own Pylance/Remote replacements (Microsoft's versions
# don't install in Cursor), plus extensions not installed in Antigravity
CURSOR_ONLY=(
  anysphere.cursorpyright
  anysphere.remote-containers
  anysphere.remote-ssh
  jebbs.plantuml
)

# Antigravity-only — installed in Antigravity, not in Cursor
ANTIGRAVITY_ONLY=(
  llvm-vs-code-extensions.vscode-clangd
  meta.pyrefly
  ms-toolsai.jupyter-keymap
  redhat.java
  shopify.ruby-lsp
  vscjava.vscode-gradle
  vscjava.vscode-java-debug
  vscjava.vscode-java-dependency
  vscjava.vscode-java-pack
  vscjava.vscode-java-test
  vscjava.vscode-maven
  vue.volar
)

for ext in "${UNIVERSAL[@]}"; do
  "$CLI" --install-extension "$ext"
done

if [[ "$CLI" == "cursor" ]]; then
  for ext in "${CURSOR_ONLY[@]}"; do
    "$CLI" --install-extension "$ext"
  done
else
  for ext in "${ANTIGRAVITY_ONLY[@]}"; do
    "$CLI" --install-extension "$ext"
  done
fi
