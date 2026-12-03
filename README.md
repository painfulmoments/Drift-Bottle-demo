# Drift Bottle · Quest 3 demo

A standalone Meta Quest 3 playtest with English narration. [Download the Windows installation bundle and Quest APK](https://github.com/painfulmoments/Drift-Bottle-demo/releases/tag/playtest-2026-11-25) · [Watch the demo](https://14mountain.com/research-vr-coping-hub#drift-bottle-demo)

## Install on your Quest 3 from Windows

1. Download **DriftBottle-Quest-Windows-Install.zip** from the release's **Assets** and use **Extract All**. Open the extracted folder. It contains the original APK, `Install-DriftBottle.cmd`, and this guide.
2. On your phone, open **Meta Horizon → your Quest 3 → Headset Settings → Developer Mode**. First-time setup requires a verified developer account and membership in a developer team. [Meta's Developer Mode guide](https://developers.meta.com/vr/documentation/android-apps/enable-developer-mode/)
3. Connect the headset to your PC with a **USB data cable**. Wear the headset, unlock it, and select **Allow** on the **Allow USB debugging** prompt for this computer. If Windows cannot detect the headset, see [Meta's Windows ADB driver instructions](https://developers.meta.com/vr/documentation/native/android/ts-adb/).
4. Double-click **Install-DriftBottle.cmd**. The first run may ask you to download Google's Windows Platform-Tools and extract the **platform-tools** folder next to the CMD. Follow the prompt, then press Enter in the installer. Your files should look like this:

        Install-DriftBottle.cmd
        DriftBottle-Quest-2026-11-25.apk
        platform-tools/adb.exe

   If ADB is already available through PATH or the default Android SDK folder, the installer can use it. It verifies the APK, selects a single authorized USB Quest and installs the app. **Success** means installation completed. No commands are required.
5. If you are in **Quest Link**, exit it. Put on the headset, open **App Library → Unknown Sources**, and launch **Drift Bottle**. Wake both Touch controllers. The app runs on the headset, and you can unplug the USB cable after installation.

**Controls:** left thumbstick to move, right thumbstick to turn, and Grip to hold a bottle. Follow the English narration.

If the CMD says the headset is unauthorized, check the USB debugging prompt inside the headset, then run it again. If it reports a signing conflict with an existing build, check that build before removing it. If Unknown Sources is missing after Success, reopen the headset library. The standalone APK is also available individually in the release for users who already have a sideloading tool.

## 中文试玩说明

1. 从发布页的 **Assets** 下载 **DriftBottle-Quest-Windows-Install.zip**，右键「全部解压缩」。
2. 在手机 Meta Horizon App 里选择 Quest 3，进入「头显设置 → 开发者模式」并打开。首次设置需要已验证的开发者账号及开发者团队。[Meta 官方说明](https://developers.meta.com/vr/documentation/android-apps/enable-developer-mode/)
3. 用 USB 数据线把头显接到电脑，戴上头显并允许 USB 调试。
4. 双击 **Install-DriftBottle.cmd**。首次检测不到 ADB 时，按提示打开 Google 官方下载页，下载 Windows Platform-Tools，把解压出来的 **platform-tools** 文件夹放到 CMD 旁边，回到窗口按 Enter。看到 **Success** 即安装完成，全程无需输入安装命令。
5. 如果正在用 Quest Link，先退出 Link。到头显的「应用库 → 未知来源」打开 **Drift Bottle**。左摇杆移动、右摇杆转向、握持键拿瓶子，默认播放英文旁白。

APK SHA-256: `fb94b22f5ca3fea9d36684da405eeb022300c585c8415f210c905591b25cd7c3`
