cask "ds-printscreen" do
  version "1.1.0"
  sha256 "88262306b579bf7e9c0045b820094099084896dd25814b9b64c5959233d3bd51"

  url "https://github.com/dstudiolabs/ds-printscreen/releases/download/v#{version}/DS-PrintScreen.dmg",
      verified: "github.com/dstudiolabs/ds-printscreen/"
  name "DS PrintScreen"
  desc "Screenshot of a screen area with arrows, frames and text"
  homepage "https://dstudio.com.ua/soft/ds-printscreen"

  livecheck do
    url "https://github.com/dstudiolabs/ds-printscreen/releases/latest/download/latest.json"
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
