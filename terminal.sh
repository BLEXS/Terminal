#!/bin/bash
# ===============================================================
# Script: xfce_terminal_default_fijo.sh
# Autor: BLEXS
# Descripción: Elimina QTerminal, fija XFCE4-Terminal como predeterminada
#              y actualiza configuraciones de XFCE y sistema.
# ===============================================================

# --- Colores ---
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
CYAN='\033[1;36m'
NC='\033[0m'

echo -e "${CYAN}⚙️  Configurando XFCE4-Terminal como terminal predeterminada...${NC}"
sleep 1

# --- Verificar permisos ---
if [ "$EUID" -ne 0 ]; then
  echo -e "${RED}❌ Ejecuta como root: sudo $0${NC}"
  exit 1
fi

USER_HOME=$(eval echo "~$SUDO_USER")
HELPERS_FILE="$USER_HOME/.config/xfce4/helpers.rc"

# --- Paso 1: Eliminar QTerminal sin romper XFCE ---
if dpkg -l | grep -q "qterminal"; then
  echo -e "${YELLOW}🧹 Eliminando QTerminal...${NC}"
  apt purge -y qterminal --autoremove || echo -e "${RED}⚠️ No se pudo eliminar QTerminal completamente.${NC}"
else
  echo -e "${GREEN}✅ QTerminal ya no está instalado.${NC}"
fi

# --- Paso 2: Asegurar instalación de XFCE4-Terminal ---
if ! command -v xfce4-terminal &>/dev/null; then
  echo -e "${YELLOW}📦 Instalando XFCE4-Terminal...${NC}"
  apt update -y && apt install -y xfce4-terminal || {
    echo -e "${RED}❌ Error al instalar XFCE4-Terminal.${NC}"
    exit 1
  }
else
  echo -e "${GREEN}✅ XFCE4-Terminal ya está instalado.${NC}"
fi

# --- Paso 3: Fijar como predeterminada en alternativas ---
TERMINAL_BIN="/usr/bin/xfce4-terminal"
update-alternatives --install /usr/bin/x-terminal-emulator x-terminal-emulator "$TERMINAL_BIN" 100
update-alternatives --set x-terminal-emulator "$TERMINAL_BIN"

# --- Paso 4: Forzar en helpers de XFCE ---
echo -e "${YELLOW}🧭 Ajustando helper de XFCE...${NC}"
mkdir -p "$USER_HOME/.config/xfce4"
if [ -f "$HELPERS_FILE" ]; then
  sed -i 's/^TerminalEmulator=.*/TerminalEmulator=xfce4-terminal/' "$HELPERS_FILE"
else
  echo "TerminalEmulator=xfce4-terminal" > "$HELPERS_FILE"
fi
chown "$SUDO_USER:$SUDO_USER" "$HELPERS_FILE"

# --- Paso 5: Reconfigurar MIME handlers ---
echo -e "${YELLOW}🔧 Ajustando asociaciones del sistema...${NC}"
xdg-mime default xfce4-terminal.desktop x-scheme-handler/terminal
update-desktop-database &>/dev/null

# --- Paso 6: Configurar Ctrl+Alt+T ---
echo -e "${YELLOW}⌨️ Configurando atajo Ctrl+Alt+T...${NC}"
sudo -u "$SUDO_USER" xfconf-query -c xfce4-keyboard-shortcuts \
  -p "/commands/custom/<Primary><Alt>t" -n -t string -s "xfce4-terminal" 2>/dev/null

# --- Paso 7: Limpieza y confirmación ---
echo -e "${GREEN}✅ XFCE4-Terminal se ha establecido como terminal predeterminada.${NC}"
echo -e "${CYAN}🔁 Reiniciando el sistema para aplicar los cambios...${NC}"
sleep 3
reboot
