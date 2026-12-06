cask "ds-talkprint" do
  version "1.0"
  sha256 "f564709f630e0d38d135c98b081d8d1d741cef7e921c3f8909be74beae9bd282"

  url "https://github.com/dstudiolabs/ds-talkprint/releases/download/v#{version}/DS-TalkPrint.dmg",
      verified: "github.com/dstudiolabs/ds-talkprint/"
  name "DS TalkPrint"
  desc "Hold a key, speak, release: text appears at the cursor"
  homepage "https://dstudio.com.ua/soft/ds-talkprint"

  livecheck do
    url "https://dstudio.com.ua/soft/ds-talkprint/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS TalkPrint.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.dictation",
    "~/Library/Preferences/ua.dstudio.dictation.plist",
    "~/Library/Caches/ua.dstudio.dictation",
    "~/Library/HTTPStorages/ua.dstudio.dictation",
  ]
end
