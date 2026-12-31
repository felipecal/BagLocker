<p align="center"><img src="BagLocker/assets/BagLockerIcon.png" width="200" alt="Pixel art backpack with a golden padlock"></p>

# BagLocker

A World of Warcraft addon (Retail and Forever) that locks bag items so you don't sell them by accident.

> **Status:** beta, still being tested in game.

## Features
- Alt+left-click an item to lock or unlock it
- Locked items are protected at vendors, including "Sell junk"
- Minimap button and settings (`/baglocker`)
- English and Portuguese

Locks apply to every stack of that item, on all your characters. Only the default Blizzard bags are supported.

## How to use
1. Open your bags and Alt+left-click the item you want to keep.
2. A padlock appears on it.
3. Visit a vendor and sell as usual: locked items stay with you.
4. Alt+left-click again to unlock.

## Installation
Copy the `BagLocker` folder into `World of Warcraft/_retail_/Interface/AddOns/` (Forever: `_forever_`) and restart the game.

## Project layout
| Path | Content |
|---|---|
| `BagLocker/` | The addon itself (this is what gets zipped) |
| `assets/` | Logo and screenshots |
| `docs/` | CurseForge page text |

## Packaging
Zip the `BagLocker` folder, so that it is at the root of the zip, and upload it to CurseForge.

## Feedback
Found a bug? Open an issue with your game version (Retail or Forever) and the error message.

## Português
Addon para travar itens da mochila e não vendê-los sem querer. Use Alt+clique esquerdo para travar ou destravar e `/baglocker` para as configurações. Para instalar, copie a pasta `BagLocker` para `Interface/AddOns/` e reinicie o jogo.

## License
[MIT](LICENSE)
