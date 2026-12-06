cask "ds-sortmail" do
  version "1.0"
  sha256 "63e5a6678eb98748a911f38830a19e32a72dbf7f1ebb1b6d81df93b682c0ec57"

  url "https://github.com/dstudiolabs/ds-sortmail/releases/download/v#{version}/DS-SortMail.dmg",
      verified: "github.com/dstudiolabs/ds-sortmail/"
  name "DS SortMail"
  desc "Sorts your inbox with AI: important, maybe, junk — read or trash in one click"
  homepage "https://dstudio.com.ua/soft/ds-sortmail/"

  livecheck do
    url "https://github.com/dstudiolabs/ds-sortmail/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :sonoma"

  app "DS SortMail.app"

  zap trash: [
    "~/Library/Application Support/ua.dstudio.sortmail",
    "~/Library/Preferences/ua.dstudio.sortmail.plist",
    "~/Library/Caches/ua.dstudio.sortmail",
    "~/Library/HTTPStorages/ua.dstudio.sortmail",
  ]
end
