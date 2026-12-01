# Homebrew cask for the Reclaim app. scripts/update-tap.sh fills in VERSION and SHA256 from dist/.
cask "reclaim-app" do
  version "1.2.0"
  sha256 "4f7ba4ac1b651284cd617e2733cb658eed6094bfd0773002529134b321cba452"

  url "https://github.com/kstmostofa/reclaim/releases/download/v#{version}/Reclaim.dmg"
  name "Reclaim"
  desc "Storage cleaner for developer Macs"
  homepage "https://reclaim.mostofa.me"

  depends_on macos: ">= :sonoma"

  app "Reclaim.app"

  zap trash: [
    "~/Library/Application Support/Reclaim",
    "~/Library/Preferences/io.github.kstmostofa.reclaim.plist",
  ]
end
