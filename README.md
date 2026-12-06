# DStudio Homebrew tap

Free, open-source macOS apps made in [DStudio](https://dstudio.com.ua/soft).

```sh
brew tap dstudiolabs/tap
brew trust dstudiolabs/tap   # Homebrew 5: trust a third-party tap once
brew install --cask <app>
```

| App | What it does | Install |
|---|---|---|
| [DS PrintScreen](https://github.com/dstudiolabs/ds-printscreen) | Screenshot of a screen area with arrows, frames and text | `brew install --cask ds-printscreen` |
| [DS NotSleep](https://github.com/dstudiolabs/ds-notsleep) | Keep the Mac awake with the lid closed | `brew install --cask ds-notsleep` |
| [DS TalkPrint](https://github.com/dstudiolabs/ds-talkprint) | Hold a key, speak, release: text appears at the cursor | `brew install --cask ds-talkprint` |
| [DS Telegram CallRecorder](https://github.com/dstudiolabs/ds-callrecorder) | Unofficial Telegram call recorder with on-device transcription | `brew install --cask ds-callrecorder` |
| [DS ByteControl](https://github.com/dstudiolabs/ds-bytecontrol) | Internet speed and data usage in the menu bar | `brew install --cask ds-bytecontrol` |
| [DS AiLimitControl](https://github.com/dstudiolabs/ds-ailimitcontrol) | Claude and ChatGPT (Codex) subscription limits in the menu bar | `brew install --cask ds-ailimitcontrol` |
| [DS SortMail](https://github.com/dstudiolabs/ds-sortmail) | Sorts your inbox with AI: important, maybe, junk — read or trash in one click | `brew install --cask ds-sortmail` |
| [DS WinPortSoft](https://github.com/dstudiolabs/ds-winportsoft) | Run Windows games on your Mac with Wine | `brew install --cask ds-winportsoft` |

Update: `brew upgrade --cask <app>` (the apps also check for updates themselves). Remove: `brew uninstall --cask <app>`,
with settings: `brew uninstall --zap --cask <app>`.

All apps are signed with a Developer ID, notarized by Apple and licensed under MIT.

## Українською

Безкоштовні програми DStudio для Mac з відкритим кодом. Встановлення: `brew tap dstudiolabs/tap && brew trust dstudiolabs/tap && brew install --cask <програма>`.
Усі програми — на <https://dstudio.com.ua/soft>.
