# Drift Bottle — Windows PC VR play guide

**[Download the complete Windows PC VR ZIP](https://github.com/painfulmoments/Drift-Bottle-demo/releases/download/windows-pcvr-2026-12-04/DriftBottle-Windows-PCVR-2026-12-04.zip)** · [Release notes](https://github.com/painfulmoments/Drift-Bottle-demo/releases/tag/windows-pcvr-2026-12-04) · [Back to project overview](README.md)

Version: **Windows PCVR 2026-12-04**. Windows x64, OpenXR, English narration. This build runs on the PC and reaches Quest 3 through Quest Link.

## Download and extract

Download **DriftBottle-Windows-PCVR-2026-12-04.zip** (84,330,296 bytes / 80.42 MiB). Use Windows **Extract All** and open the resulting **DriftBottle-Windows-PCVR** folder. Allow **500 MB free disk space** to retain the ZIP and extracted files with working room.

The extracted folder includes:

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

Keep the complete folder together. The EXE depends on the data, DLLs and Mono runtime beside it. GitHub's automatic Source code archives are not this playable package. A GitHub account is not needed to download the public Release asset.

## Connect and launch

1. Connect Quest 3 through **Meta Horizon Link** on the Windows PC.
2. Set Meta Horizon Link as the active **OpenXR runtime**. Enter **Quest Link** inside the headset and wake both Touch controllers.
3. Double-click **DriftBottle.exe** on the PC.
4. Listen for the opening English narration about five seconds after the scene starts. If needed, choose the actual headset/headphone output in Windows sound settings.

This Windows build does not use APK installation, Developer Mode or USB debugging. For the headset-only APK, use the [standalone Quest installation guide](README.md#install-on-your-quest-3-from-windows) instead.

## Initial controls

| Input | Action |
| --- | --- |
| Left thumbstick | Move |
| Right thumbstick | Snap-turn |
| Hold Grip near a bottle | Pick up and carry the bottle |
| Carry the bottle into the blue shoreline ring | Begin the guided practice and follow the narration |
| Release Grip during a throw, when prompted | Throw the bottle toward the sea |
| Close the Windows window / Alt+F4 | Exit |

## Version and validation

This release uses OpenXR **MultiPass** and a dedicated Windows URP profile with opaque/depth textures and 1x MSAA for water compatibility. Solid bottle shells ignore the player capsule so a held bottle cannot obstruct walking and a bottle underfoot cannot lift the character. Environment contacts and ritual triggers retain their pairs.

The runtime files are byte-for-byte identical to the owner-accepted local build. Unity 2022.3.62f2 produced the Win64 / Direct3D 11 build with zero errors and no missing scene scripts. The automated physics regression passed **26 checks**, packaged GPU rendering produced **five water captures with zero errors**, and normal desktop/XR startup was checked for 15 seconds without managed exceptions. The owner playtested and accepted the build on **4 December 2026** before publication. This does not claim that every headset, connection method or PC configuration has been tested.

## Verify the download

SHA-256 of **DriftBottle-Windows-PCVR-2026-12-04.zip**:

```text
4e815882bac6caa54c08494e77166650b20f765bb34f78194047a4577acdf3dd
```

From the folder containing the downloaded ZIP, PowerShell can calculate it with:

```powershell
Get-FileHash -LiteralPath .\DriftBottle-Windows-PCVR-2026-12-04.zip -Algorithm SHA256
```

Compare the result with [SHA256SUMS.txt](SHA256SUMS.txt). The ZIP passed CRC testing, and every included runtime file was compared with the accepted build. A second **SHA256SUMS.txt** inside the extracted folder lists the hashes of the individual files.

## Troubleshooting

- **Only a desktop window or no VR view:** enter Quest Link first, confirm Link is the active OpenXR runtime, then reopen the game.
- **No narration:** wait for scene startup, then check the Windows audio output and volume for the actual headset/headphones.
- **Missing DLL or data error:** extract the complete ZIP again and keep its folder structure intact.
- **Unexpected behavior:** report the Windows version, GPU, headset/Link connection, reproduction steps, and the relevant error text. Avoid posting personal recordings or unrelated private logs.

The package contains the playable build and runtime dependencies. Existing rights in the game assets and runtime components apply; Unity project/editor source is not included.
