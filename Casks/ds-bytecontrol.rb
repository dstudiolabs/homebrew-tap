cask "ds-bytecontrol" do
  version "1.0"
  sha256 "0797acf0d6d2133783eb97b5a1ad309b5c4c4ddbbb13fd7a3a4a77c04c990993"

  url "https://github.com/dstudiolabs/ds-bytecontrol/releases/download/v#{version}/DS-ByteControl.dmg",
      verified: "github.com/dstudiolabs/ds-bytecontrol/"
  name "DS ByteControl"
  desc "Internet speed and data usage in the menu bar"
  homepage "https://dstudio.com.ua/soft/ds-bytecontrol/"

  livecheck do
    url "https://dstudio.com.ua/soft/ds-bytecontrol/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS ByteControl.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.traffic",
    "~/Library/Preferences/ua.dstudio.traffic.plist",
    "~/Library/Caches/ua.dstudio.traffic",
    "~/Library/HTTPStorages/ua.dstudio.traffic",
  ]
end
