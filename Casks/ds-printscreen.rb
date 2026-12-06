cask "ds-printscreen" do
  version "1.0"
  sha256 "7c57c9c915f91becb4d7470bf8113fdf33809328f5a4e201db18f040f01ff081"

  url "https://github.com/dstudiolabs/ds-printscreen/releases/download/v#{version}/DS-PrintScreen.dmg",
      verified: "github.com/dstudiolabs/ds-printscreen/"
  name "DS PrintScreen"
  desc "Screenshot of a screen area with arrows, frames and text"
  homepage "https://dstudio.com.ua/soft/ds-printscreen"

  livecheck do
    url "https://dstudio.com.ua/soft/ds-printscreen/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS PrintScreen.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.screenshot",
    "~/Library/Preferences/ua.dstudio.screenshot.plist",
    "~/Library/Caches/ua.dstudio.screenshot",
    "~/Library/HTTPStorages/ua.dstudio.screenshot",
  ]
end
