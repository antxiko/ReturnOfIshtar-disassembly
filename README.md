# The Return of Ishtar - commented disassembly

*(También [en castellano](README.es.md).)*

The commented disassembly of **The Return of Ishtar** (Namcot, 1988) for the MSX2: a 256 KB MegaROM with a 16 KB ASCII mapper.

- **100%** of the binary explained: 39,876 bytes of code and 222,268 of named data; not one byte unassigned.
- **52.3%** of the instructions commented (in Spanish), 2,336 routines and labels.
- The 16 banks reassemble into the dump **byte for byte** (`make verify`).
- All 128 floors with their enemies and where every door leads: [THE TOWER](docs/THE-TOWER.md). What each of the 64 spells really does: [THE SPELLS](docs/THE-SPELLS.md).
- Every picture and sound comes from reading the ROM or running it on a Z80 written in Python (`make imagenes`, `make gif`, `make musica`).
- Hidden chests, 122 fake keys, a sleeping man, a password worth 65,535 MP and a few bugs, in [SECRETS](docs/SECRETS.md).

The website: <https://antxiko.github.io/ReturnOfIshtar-disassembly/>
(in Spanish: <https://antxiko.github.io/ReturnOfIshtar-disassembly/es/>).

## Rebuilding it

The ROM image is not distributed. Put yours in the root as `returnofishtar.rom` (sha1 `d17acc97...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Namco (Bandai Namco) and its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
