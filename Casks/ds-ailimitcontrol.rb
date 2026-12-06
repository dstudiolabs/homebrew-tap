cask "ds-ailimitcontrol" do
  version "1.0"
  sha256 "ce51994a638582b7385def84fb96022053c7244a54e6f15baacb2ec2a9d4c0c1"

  url "https://github.com/dstudiolabs/ds-ailimitcontrol/releases/download/v#{version}/DS-AiLimitControl.dmg",
      verified: "github.com/dstudiolabs/ds-ailimitcontrol/"
  name "DS AiLimitControl"
  desc "Claude and ChatGPT (Codex) subscription limits in the menu bar"
  homepage "https://dstudio.com.ua/soft/ds-ailimitcontrol/"

  livecheck do
    url "https://dstudio.com.ua/soft/ds-ailimitcontrol/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS AiLimitControl.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.ailimits",
    "~/Library/Preferences/ua.dstudio.ailimits.plist",
    "~/Library/Caches/ua.dstudio.ailimits",
    "~/Library/HTTPStorages/ua.dstudio.ailimits",
  ]
end
