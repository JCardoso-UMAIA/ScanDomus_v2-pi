#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-$HOME/ScanDomus_v2-pi}"
PYTHON_BIN="python3"

echo "[1/5] Atualizar pacotes..."
sudo apt-get update

echo "[2/5] Instalar dependências do sistema..."
sudo apt-get install -y \
  python3 \
  python3-pip \
  python3-venv \
  nmap \
  tshark \
  libcap2-bin

echo "[3/5] Configurar permissões de captura para dumpcap..."
if command -v dumpcap >/dev/null 2>&1; then
  sudo setcap cap_net_raw,cap_net_admin=eip "$(command -v dumpcap)" || true
fi

echo "[4/5] Criar ambiente virtual e instalar dependências Python..."
cd "$PROJECT_DIR"
$PYTHON_BIN -m venv .venv
source .venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt

echo "[5/5] Setup concluído."
echo "Executa a app com: source .venv/bin/activate && streamlit run Scandomus.py"
