cask "ds-talkprint" do
  version "1.0.1"
  sha256 "fc9003d00fc304ccb97f9b6c9db5cdf68775f5f93e62ad739535aebf4ccb90b9"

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
