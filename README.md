# Drift Bottle · Quest 3 demo

A standalone Meta Quest 3 playtest with English narration. This repository distributes the original APK and the installation guide.

[Download the APK from Releases](https://github.com/painfulmoments/Drift-Bottle-demo/releases/tag/playtest-2026-11-25) · [Project and video](https://14mountain.com/research-vr-coping-hub#drift-bottle-demo)

## Install and play

1. Enable Developer Mode for your Quest 3 in the Meta Horizon mobile app. Follow the [Meta device setup guide](https://developers.meta.com/vr/documentation/android-apps/enable-developer-mode/) for first-time setup.
2. Install [Android SDK Platform-Tools](https://developer.android.com/tools/releases/platform-tools) on your computer. Connect the headset with a USB data cable and accept the USB debugging prompt inside the headset.
3. From the platform-tools folder, run the commands below with the APK in that folder, or use its full file path. In PowerShell, use .\adb.exe in place of adb if adb is not on PATH.

        adb devices
        adb install -r DriftBottle-Quest-2026-11-25.apk

4. After ADB reports Success, open the headset's App Library, select Unknown Sources and launch **Drift Bottle**. The demo runs directly on Quest 3.

Left thumbstick to move, right thumbstick to turn, and Grip to hold a bottle. Follow the English narration.

## 中文安装说明

在手机 Meta Horizon 应用里为 Quest 3 启用开发者模式。用 USB 数据线连接电脑，在头显中允许 USB 调试。安装 Android SDK Platform-Tools 后，按上方命令安装 APK，看到 Success 后进入头显的「应用库 → 未知来源」，打开 **Drift Bottle**。左摇杆移动、右摇杆转向，握持键拿瓶子。默认英文旁白。

SHA-256: fb94b22f5ca3fea9d36684da405eeb022300c585c8415f210c905591b25cd7c3
