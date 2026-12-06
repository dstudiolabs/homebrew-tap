cask "ds-bytecontrol" do
  version "1.0.1"
  sha256 "ce6a7f5559071c7c7463237985ee8e51465c5308e0570f1e29db50ea2f3d7d51"

  url "https://github.com/dstudiolabs/ds-bytecontrol/releases/download/v#{version}/DS-ByteControl.dmg",
      verified: "github.com/dstudiolabs/ds-bytecontrol/"
  name "DS ByteControl"
  desc "Internet speed and data usage in the menu bar"
  homepage "https://dstudio.com.ua/soft/ds-bytecontrol/"

  livecheck do
    url "https://github.com/dstudiolabs/ds-bytecontrol/releases/latest/download/latest.json"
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
