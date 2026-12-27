# Retroid Pocket Duo WebView Updater

Updates the Retroid Pocket Duo's built-in WebView from version 133 to 155 on stock Android 16. It uses Retroid's own **Run script as root** option, so you don't need a PC, an unlocked bootloader or permanent root.

> [!WARNING]
> **Use this at your own risk.** These scripts run as root. They could cause data loss, a boot loop or a factory reset. Back up your saves before you start, and read the [disclaimer](#disclaimer).

## Why this exists

Android only lets certain packages act as the system WebView, and the list is built into the firmware. On the Duo, that list has a single entry: `com.android.webview`. Google's WebView (`com.google.android.webview`) installs fine, but it never shows up under Developer options → WebView implementation.

Installing a newer `com.android.webview` doesn't normally work either, because Android refuses an update that isn't signed with the same key as the original.

## What you need

- A Retroid Pocket Duo on stock Android 16. The scripts stop on any other model or Android version.
- At least 1 GB of free internal storage and 30% battery.
- [Android System WebView 155.0.8059.39 by LineageOS](https://www.apkmirror.com/apk/lineageos/android-system-webview-2/android-system-webview-155-0-8059-39-release/android-system-webview-155-0-8059-39-2-android-apk-download/) from APKMirror. Get the **arm64-v8a + armeabi-v7a** version (247 MB).

The scripts only accept that exact file:

```
SHA-256  00c422c032cff6e4f893815849379b71a9c24831eaca79301f0e7fb75fd57140
```

## Steps

1. **Back up the saves on your internal storage.**
2. On the Duo, download the APK linked above. Leave it in Download and don't install it.
3. Download [this kit as a ZIP](https://github.com/dannyhand/RetroidDuo-WebView-Updater/archive/refs/heads/main.zip) and unzip it into Download.
4. Go to **Settings → Handheld Settings → Advanced → Run script as root** and run `1-check.sh`. It doesn't install anything.
5. Open `webview-swap-log.txt` in Download and read the first line:
   - **READY:** go on to the next step.
   - **NOT READY:** the line says what to fix.
   - **STILL CHECKING:** close the file and open it again in a minute.
6. Close your games and run `2-swap.sh` the same way. Leave the Duo open and don't touch it. The screen goes black, Android comes back for a while, and then the Duo reboots by itself.
7. Run `1-check.sh` again. **DONE** means the new WebView is installed. Developer options → WebView implementation should show 155.0.8059.39.

You can delete the APK and the kit afterwards.

## If something goes wrong

- If a step fails, the script reboots the Duo, which should bring back the stock WebView. The reason is in `webview-swap-log.txt`.
- If the screen stays black for more than 10 minutes, hold the power button until the Duo restarts.
- If you open an issue, include the whole log.

## Undo

Open the app info page that shows `com.android.webview` at the bottom, tap the three dots and choose **Uninstall updates**. Then reboot. This goes back to the stock version 133, even if you've installed newer updates since. To get off 133 again, you'd need the scripts again.

## Later updates

Once 155 is in place, newer WebViews signed by LineageOS install over it like any other app update, without the scripts. This has worked on a real Duo with 159.0.8154.80. WebViews from anyone else are refused, because they're signed with a different key.

New versions show up on [APKMirror](https://www.apkmirror.com/apk/lineageos/android-system-webview-2/), but it can be weeks behind LineageOS. The current one is also inside LineageOS's [official builds for the Duo](https://download.lineageos.org/devices/RPDuo/builds), at `app/webview/webview.apk` in the product partition. That's where 159 came from.

## How it works

1. `2-swap.sh` tries a normal install first. If Android refuses it only because of the signature, the script goes on.
2. It mounts a folder with the new WebView over the stock WebView's folder. The mount exists in memory only. No system partition is written to.
3. It restarts Android. Android finds a system package with a new signature, accepts it and records the new signature. Its log then says `System package com.android.webview signature changed; retaining data`.
4. It installs the same APK as a normal update. The signature now matches, so Android allows it.
5. It reboots. The mount is gone and the stock files are untouched, but the update stays.

Retroid's script runner runs a script one line at a time, each in its own shell. That's why `1-check.sh` and `2-swap.sh` each hold a single command that starts the real script in `files/`. That one is named `.txt` so nobody picks it by mistake.

## Status

- Worked on one Retroid Pocket Duo with stock firmware V1.0.0.157 (Android 16) in December 2026. Android's log shows that it accepted the new signature, and the update was still in place after a reboot.
- That was the first version of the scripts. In the current one, the trial install has moved from `1-check.sh` to the start of `2-swap.sh`. The new `1-check.sh` has run on the same Duo. The new `2-swap.sh` has only been tested in a simulation, but it takes the same steps in the same order.
- The Duo Lite is untested, so the scripts stop on it.
- Reports from other Duos and firmware versions are welcome. Please include the whole log.

## Credits

- [LineageOS](https://lineageos.org) for the WebView builds
- [AynRamScript](https://github.com/asa07-salihg/AynRamScript) and [DuoTune](https://github.com/NouraWhyNot/DuoTune) for documenting how Run script as root behaves
- [RPD Screenmod](https://github.com/James88723/rpd-screenmod) for showing that mounting over system files works on the Duo

## Disclaimer

This is an unofficial project. It isn't affiliated with, endorsed by or supported by Retroid, LineageOS, Google or APKMirror.

Everything here is provided "as is", without warranty of any kind. You use it entirely at your own risk, and you alone are responsible for what happens to your device and your data.

To the fullest extent the law allows, the author and contributors aren't liable for any claim, damage or loss that comes from using, misusing or being unable to use these scripts or instructions. That includes lost data, a device that doesn't start or work properly, and lost warranty coverage.

If you don't agree to this, don't use these scripts. The full license terms are in [LICENSE](LICENSE) (MIT).
