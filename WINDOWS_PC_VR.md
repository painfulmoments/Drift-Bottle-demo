# Drift Bottle — Windows PC VR play guide

**[Download the complete Windows ZIP](https://github.com/painfulmoments/Drift-Bottle-demo/releases/download/windows-pcvr-2026-12-04-grounded/DriftBottle-Windows-PCVR-2026-12-04-Floor-Start.zip)** · [Release notes](https://github.com/painfulmoments/Drift-Bottle-demo/releases/tag/windows-pcvr-2026-12-04-grounded) · [Project overview](README.md)

Version: **Windows PC VR, December 4, 2026**. Windows x64 · Quest Link / OpenXR · English narration.

## Download and extract

Download **DriftBottle-Windows-PCVR-2026-12-04-Floor-Start.zip**: **84,338,277 bytes / 80.43 MiB**. Use Windows **Extract All** and open the resulting **DriftBottle-Windows-PCVR** folder. Allow **500 MB free space** for the ZIP, extracted files and working room.

```text
DriftBottle-Windows-PCVR/
  DriftBottle.exe
  DriftBottle_Data/
  UnityPlayer.dll
  UnityCrashHandler64.exe
  MonoBleedingEdge/
  README.txt
  VERSION.txt
  SHA256SUMS.txt
```

Keep the complete folder together. The EXE requires the data and runtime files beside it. A separate **Executable only** attachment is available on the release for component-level use; it is the same EXE included in the ZIP and cannot run independently. GitHub's automatic Source code archives are not playable packages. Public downloads require no GitHub account.

## Connect, listen, then act

1. Connect Quest 3 through **Meta Horizon Link** on the Windows PC.
2. Set Link as the active **OpenXR runtime**, enter **Quest Link** inside the headset, and wake both Touch controllers.
3. Double-click **DriftBottle.exe** on the PC.
4. Once the scene opens, **wait about three seconds for the English voice guidance to begin**. Follow it throughout the experience, and **pick up a bottle only when the voice asks you to**. Picking one up early can skip some of the opening guidance.

Use the actual headset/headphone audio output in Windows. If you picked up a bottle before the opening instructions and want to hear them in full, restart the demo and follow the voice prompts before touching a bottle.

This Windows build does not use APK installation, Developer Mode or USB debugging. For the headset-only APK, use the [standalone Quest installation guide](README.md#install-on-your-quest-3-from-windows).

## Controls

| Input | Action |
| --- | --- |
| Left thumbstick | Move |
| Right thumbstick | Snap-turn |
| Hold Grip near a bottle, **when prompted** | Pick it up and carry it |
| Carry the bottle into the blue shoreline ring | Follow the voice through the guided practice |
| Release Grip during a throw, **when prompted** | Throw the bottle toward the sea |
| Close the Windows window / Alt+F4 | Exit |

## December 4 Windows update

The beach scene starts at ground level in front of the bottle table. English voice guidance begins about three seconds after the scene appears.

## Verify the ZIP

SHA-256 of **DriftBottle-Windows-PCVR-2026-12-04-Floor-Start.zip**:

```text
9fb184e2c141bde6d7e9eaabe9028f18eccfe910494b6d352eeac7324f5a3aa2
```

From the folder containing the downloaded ZIP:

```powershell
Get-FileHash -LiteralPath .\DriftBottle-Windows-PCVR-2026-12-04-Floor-Start.zip -Algorithm SHA256
```

Compare with [SHA256SUMS.txt](SHA256SUMS.txt). ZIP CRC and every included runtime-file hash were verified against the validated local release build. A separate per-file **SHA256SUMS.txt** is included inside the extracted folder.

## Troubleshooting

- **Only a desktop window or no VR view:** enter Quest Link first, confirm Link is the active OpenXR runtime, then reopen the game.
- **No voice yet:** wait about three seconds after the scene opens without picking up a bottle, then check Windows audio output and volume. Early pickup can advance to later guidance.
- **Missing DLL or data:** extract the complete ZIP again and keep its folder structure intact.
- **Unexpected behavior:** report the Windows version, GPU, headset/Link connection, reproduction steps and relevant error text. Avoid posting unrelated private logs or personal recordings.

Existing rights in game assets and runtime components apply. The package includes the playable build and dependencies; Unity project/editor source is not included.
