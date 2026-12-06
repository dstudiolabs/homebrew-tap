cask "ds-callrecorder" do
  version "1.0"
  sha256 "bc99c27e7969800fa64b441bbe59057dac25f0c6db56ad9a84e0a20d9cd6ee01"

  url "https://github.com/dstudiolabs/ds-callrecorder/releases/download/v#{version}/DS-CallRecorder.dmg",
      verified: "github.com/dstudiolabs/ds-callrecorder/"
  name "DS Telegram CallRecorder"
  desc "Unofficial Telegram call recorder with on-device transcription"
  homepage "https://dstudio.com.ua/soft/calls"

  livecheck do
    url "https://dstudio.com.ua/soft/calls/latest.json"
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
