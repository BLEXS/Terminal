# ⚙️ XFCE Terminal Fixer

![OS](https://img.shields.io/badge/OS-Kali_Linux_|_XFCE-blue?logo=kalilinux)
![Language](https://img.shields.io/badge/Language-Bash-green?logo=gnubash)
![License](https://img.shields.io/badge/License-MIT-yellow)

Este script automatiza la transición de `QTerminal` a `XFCE4-Terminal` como la terminal predeterminada del sistema. Está diseñado especialmente para usuarios de Kali Linux o entornos XFCE que prefieren la estabilidad y el manejo de atajos de la terminal nativa de XFCE.

## 🛠️ ¿Qué hace este script?

1.  **Eliminación Limpia:** Desinstala `QTerminal` y elimina sus dependencias innecesarias.
2.  **Instalación Asegurada:** Verifica e instala `xfce4-terminal` si no está presente.
3.  **Prioridad en el Sistema:** Configura `update-alternatives` para que sea la opción global.
4.  **Ajuste de Helpers:** Modifica el archivo `helpers.rc` de XFCE para forzar la elección.
5.  **Atajos de Teclado:** Configura automáticamente `Ctrl+Alt+T` para abrir la terminal de XFCE.
6.  **MIME Handlers:** Ajusta las asociaciones del sistema para esquemas de terminal.

## 🚀 Uso Rápido

> **Aviso:** El script reiniciará el sistema automáticamente al finalizar para aplicar todos los cambios de configuración.

1. **Descarga el script:**
   ```bash
   git clone [https://github.com/BLEXS/xfce-terminal-fix.git](https://github.com/BLEXS/xfce-terminal-fix.git)
   cd xfce-terminal-fix
