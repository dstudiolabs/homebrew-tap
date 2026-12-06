cask "ds-ailimitcontrol" do
  version "1.0.1"
  sha256 "d2bdbd7a086bb7a0c6b16898d3b6718944435b2bdfba636796e5e2b8d416666f"

  url "https://github.com/dstudiolabs/ds-ailimitcontrol/releases/download/v#{version}/DS-AiLimitControl.dmg",
      verified: "github.com/dstudiolabs/ds-ailimitcontrol/"
  name "DS AiLimitControl"
  desc "Claude and ChatGPT (Codex) subscription limits in the menu bar"
  homepage "https://dstudio.com.ua/soft/ds-ailimitcontrol/"

  livecheck do
    url "https://github.com/dstudiolabs/ds-ailimitcontrol/releases/latest/download/latest.json"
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
