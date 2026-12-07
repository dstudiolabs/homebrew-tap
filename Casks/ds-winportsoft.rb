cask "ds-winportsoft" do
  version "1.0.1"
  sha256 "877ea7def91d22dabe1e6b5bde6de160863c3e6ff8b460843da5298fba0f8942"

  url "https://github.com/dstudiolabs/ds-winportsoft/releases/download/v#{version}/DS-WinPortSoft.dmg",
      verified: "github.com/dstudiolabs/ds-winportsoft/"
  name "DS WinPortSoft"
  desc "Run Windows games on your Mac with Wine"
  homepage "https://dstudio.com.ua/soft/ds-winportsoft/"

  livecheck do
    url "https://github.com/dstudiolabs/ds-winportsoft/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS WinPortSoft.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.winportsoft",
    "~/Library/Preferences/ua.dstudio.winportsoft.plist",
    "~/Library/Caches/ua.dstudio.winportsoft",
    "~/Library/HTTPStorages/ua.dstudio.winportsoft",
  ]
end
