cask "ds-talkprint" do
  version "1.0.2"
  sha256 "d168cdd5f0d74efea4f943c705bfc4ae98268f3dab44f6808b9fab8d8a5cfa6f"

  url "https://github.com/dstudiolabs/ds-talkprint/releases/download/v#{version}/DS-TalkPrint.dmg",
      verified: "github.com/dstudiolabs/ds-talkprint/"
  name "DS TalkPrint"
  desc "Hold a key, speak, release: text appears at the cursor"
  homepage "https://dstudio.com.ua/soft/ds-talkprint"

  livecheck do
    url "https://github.com/dstudiolabs/ds-talkprint/releases/latest/download/latest.json"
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
