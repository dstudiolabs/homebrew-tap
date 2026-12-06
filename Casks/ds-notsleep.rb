cask "ds-notsleep" do
  version "1.0"
  sha256 "b8bb418fabcabb205cf88d8d4b7c3e7bf079f6d9f457c381825f945b9b7b0301"

  url "https://github.com/dstudiolabs/ds-notsleep/releases/download/v#{version}/DS-NotSleep.dmg",
      verified: "github.com/dstudiolabs/ds-notsleep/"
  name "DS NotSleep"
  desc "Keep the Mac awake with the lid closed"
  homepage "https://dstudio.com.ua/soft/ds-notsleep"

  livecheck do
    url "https://dstudio.com.ua/soft/ds-notsleep/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS NotSleep.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.nosleep2",
    "~/Library/Preferences/ua.dstudio.nosleep2.plist",
    "~/Library/Caches/ua.dstudio.nosleep2",
    "~/Library/HTTPStorages/ua.dstudio.nosleep2",
  ]
end
