# Library Games - Ladydebug

Baixe todos os games e organize sua biblioteca pessoal. Baixou os jogos e agora esta com tudo bagunçado no seu computador (Ou servidor de jogos)? Esse script simples serve para criar pastas de modo organizado e centralizado. Baixou salvou, pronto!

## Estrutura

```txt
Emulators/                          ← raiz (dg_external_games_root)
├── EmuDeck/
│   ├── Emulation/
│   │   └── bios/                   ← BIOS, firmware, keys
│   ├── roms/                       ← sistemas "leves"
│   │   ├── n64/  psx/  gc/  psp/  psvita/
│   │   ├── nes/  snes/  gb/ gbc/ gba/ nds/
│   │   └── dreamcast/ saturn/ segacd/ genesis/ arcade/
│   └── roms_heavy/                 ← sistemas "pesados" (ISO/BluRay)
│       ├── ps2/  ps3/  ps4/
│       ├── wii/  wiiu/  switch/
│       ├── xbox/  xbox360/
│       ├── ps3-DLC/                ← .pkg de DLC/patch (RPCS3)
│       ├── switch_updates/         ← updates/DLC de Switch
│       └── switch_cheats/          `← cheats formato Atmosphere
└── ROMS_FINAL/                     ← opcional (conjunto curado)
```

## Organização

Nomes das pastas são fixos. O ES-DE identifica cada console pelo nome da pasta. PS1 é psx (não ps1), GameCube é gc, Mega Drive é genesis. Se renomear, o console some do frontend.

Split roms vs roms_heavy. O repo separa sistemas leves (cartucho) dos pesados (ISO/BluRay) — provavelmente porque o dono monta os pesados de um storage diferente (NAS). Se você tem tudo no mesmo disco, pode jogar todos em roms e deixar roms_heavy só para os extras. É só mover as linhas entre os arrays LIGHT_SYSTEMS e HEAVY_SYSTEMS no script.

PS4 e PS3 têm layout próprio. PS4 espera títulos já extraídos (ps4/CUSA00003/eboot.bin), não .pkg cru. PS3 espera o jogo + os patches indo para ps3-DLC para o role de DLC do repo extrair no dev_hdd0/game/ do RPCS3.

Para usar: baixe o script, ajuste o DEFAULT_ROOT (ou passe o caminho como argumento) e rode. É idempotente, então pode rodar de novo sem medo:

```bash
chmod +x setup-biblioteca.sh

./setup-biblioteca.sh /mnt/games/Emulators
```

## Important

Um ponto que quero deixar claro antes de você seguir: o script só cria as pastas — não busca, baixa nem move ROMs, BIOS ou keys. O próprio [repo do Akita](https://github.com/akitaonrails/distrobox-gaming) segue essa mesma regra (ele detecta, linka e configura o que já existe na sua máquina). Então a estrutura fica pronta para você depositar a sua biblioteca própria.
