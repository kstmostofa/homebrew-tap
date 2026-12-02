# Homebrew cask for the Reclaim app. scripts/update-tap.sh fills in VERSION and SHA256 from dist/.
cask "reclaim-app" do
  version "1.3.0"
  sha256 "b9716ce199e3bf0381e28c93f19f6c65b20dd51e73426709c7d0e323a4c75a76"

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
