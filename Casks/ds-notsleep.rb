cask "ds-notsleep" do
  version "1.0.1"
  sha256 "c7dca2d3012b8478dd139000aa58bfe9055deb9d1b21b5684fdcda3403de10bc"

  url "https://github.com/dstudiolabs/ds-notsleep/releases/download/v#{version}/DS-NotSleep.dmg",
      verified: "github.com/dstudiolabs/ds-notsleep/"
  name "DS NotSleep"
  desc "Keep the Mac awake with the lid closed"
  homepage "https://dstudio.com.ua/soft/ds-notsleep"

  livecheck do
    url "https://github.com/dstudiolabs/ds-notsleep/releases/latest/download/latest.json"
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
