#!/usr/bin/env bash
set -e

pnpm install

sudo apt update
sudo apt install -y python3.13-venv

python3 -m venv .devcontainer/.venv-zensical
.devcontainer/.venv-zensical/bin/pip install zensical
echo 'export PATH="$PWD/.devcontainer/.venv-zensical/bin:$PATH"' >> ~/.bashrc