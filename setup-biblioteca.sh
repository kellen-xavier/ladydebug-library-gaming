#!/usr/bin/env bash
#
# setup-biblioteca.sh
# Cria a estrutura de pastas da biblioteca de jogos no padrao EmuDeck / ES-DE,
# compativel com o projeto akitaonrails/distrobox-gaming.
#
# Uso:
#   ./setup-biblioteca.sh /caminho/da/raiz/dos/jogos
#   ./setup-biblioteca.sh                 # usa o DEFAULT_ROOT abaixo
#
# Idempotente: pode rodar quantas vezes quiser, so cria o que faltar.

set -euo pipefail

# -------------------------------------------------------------------
# 1) Raiz da biblioteca (equivalente a dg_external_games_root)
# -------------------------------------------------------------------
DEFAULT_ROOT="/mnt/games/Emulators"
ROOT="${1:-$DEFAULT_ROOT}"

EMUDECK="$ROOT/EmuDeck"
BIOS="$EMUDECK/Emulation/bios"
ROMS="$EMUDECK/roms"              # sistemas "leves" (cartucho / disco pequeno)
ROMS_HEAVY="$EMUDECK/roms_heavy"  # sistemas "pesados" (ISO/BluRay grande)
ROMS_FINAL="$ROOT/ROMS_FINAL"     # opcional: conjunto curado/final

# -------------------------------------------------------------------
# 2) Sistemas LEVES  -> EmuDeck/roms
#    (nomes de pasta EXATOS que o ES-DE reconhece)
# -------------------------------------------------------------------
LIGHT_SYSTEMS=(
  n64          # Nintendo 64
  nds          # Nintendo DS
  gb           # Game Boy
  gbc          # Game Boy Color
  gba          # Game Boy Advance
  nes          # NES / Famicom
  snes         # Super Nintendo
  gc           # GameCube
  psx          # PlayStation 1   (ATENCAO: e "psx", nao "ps1")
  psp          # PlayStation Portable
  psvita       # PS Vita
  dreamcast    # Sega Dreamcast
  saturn       # Sega Saturn
  segacd       # Sega CD
  genesis      # Mega Drive / Genesis
  arcade       # Arcade (MAME/FBNeo)
)

# -------------------------------------------------------------------
# 3) Sistemas PESADOS -> EmuDeck/roms_heavy
# -------------------------------------------------------------------
HEAVY_SYSTEMS=(
  ps2          # PlayStation 2
  ps3          # PlayStation 3
  ps4          # PlayStation 4 (titulos EXTRAIDOS: CUSAxxxxx/eboot.bin)
  wii          # Nintendo Wii
  wiiu         # Nintendo Wii U
  switch       # Nintendo Switch
  xbox         # Xbox original
  xbox360      # Xbox 360
)

# -------------------------------------------------------------------
# 4) Pastas de EXTRAS (DLC / updates / cheats) esperadas pelo repo
# -------------------------------------------------------------------
EXTRA_DIRS=(
  "$ROMS_HEAVY/ps3-DLC"          # .pkg de DLC/patch de PS3 (RPCS3)
  "$ROMS_HEAVY/switch_updates"   # .nsp/.nsz/.xci de update/DLC de Switch
  "$ROMS_HEAVY/switch_cheats"    # cheats formato Atmosphere
)

# ===================================================================
#  Execucao
# ===================================================================
echo ">> Raiz da biblioteca: $ROOT"
echo ">> Criando estrutura base..."
mkdir -p "$BIOS" "$ROMS" "$ROMS_HEAVY" "$ROMS_FINAL"

echo ">> Criando sistemas leves em: $ROMS"
for sys in "${LIGHT_SYSTEMS[@]}"; do
  mkdir -p "$ROMS/$sys"
done

echo ">> Criando sistemas pesados em: $ROMS_HEAVY"
for sys in "${HEAVY_SYSTEMS[@]}"; do
  mkdir -p "$ROMS_HEAVY/$sys"
done

echo ">> Criando pastas de extras (DLC/updates/cheats)..."
for dir in "${EXTRA_DIRS[@]}"; do
  mkdir -p "$dir"
done

# .keep para o git/rsync nao ignorar pastas vazias (opcional)
find "$ROMS" "$ROMS_HEAVY" -type d -empty -exec touch {}/.keep \;

echo ""
echo ">> Concluido. Arvore criada:"
echo ""
# Mostra a arvore se o comando existir; senao usa find
if command -v tree >/dev/null 2>&1; then
  tree -a -L 3 "$ROOT"
else
  find "$ROOT" -maxdepth 3 -type d | sort
fi

cat <<EOF

-------------------------------------------------------------------
LEMBRETES DE USO
-------------------------------------------------------------------
- PS1 usa a pasta "psx" (nao "ps1"). GameCube usa "gc".
- PS4: coloque titulos JA EXTRAIDOS, um diretorio por jogo:
    $ROMS_HEAVY/ps4/CUSA00003/eboot.bin
  Nao deixe .pkg cru aqui.
- BIOS/firmware/keys vao em: $BIOS
- Aponte as variaveis do distrobox-gaming para esta raiz, ex.:
    dg_external_games_root: $ROOT
    dg_rom_root:            $ROMS
    dg_rom_heavy_root:      $ROMS_HEAVY
    dg_bios_root:           $BIOS
-------------------------------------------------------------------
EOF
