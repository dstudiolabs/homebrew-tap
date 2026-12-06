cask "ds-callrecorder" do
  version "1.0.1"
  sha256 "e0cb20693ecaf8e9445bafe55137adb99f8209c8eed30eb79a4ca681b882a459"

  url "https://github.com/dstudiolabs/ds-callrecorder/releases/download/v#{version}/DS-CallRecorder.dmg",
      verified: "github.com/dstudiolabs/ds-callrecorder/"
  name "DS Telegram CallRecorder"
  desc "Unofficial Telegram call recorder with on-device transcription"
  homepage "https://dstudio.com.ua/soft/ds-callrecorder/"

  livecheck do
    url "https://github.com/dstudiolabs/ds-callrecorder/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS Telegram CallRecorder.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.calls",
    "~/Library/Preferences/ua.dstudio.calls.plist",
    "~/Library/Caches/ua.dstudio.calls",
    "~/Library/HTTPStorages/ua.dstudio.calls",
  ]
end
