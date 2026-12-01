# Homebrew formula for the reclaim command. scripts/update-tap.sh fills in VERSION and SHA256 from dist/.
class Reclaim < Formula
  desc "Find and clean what developer tools leave on your Mac"
  homepage "https://reclaim.mostofa.me"
  url "https://github.com/kstmostofa/reclaim/releases/download/v1.2.0/reclaim-cli.tar.gz"
  version "1.2.0"
  sha256 "c74e4699e811eee7407e67f3d39c7b16603b0002faec892fcc0bbfbdf05a9a6a"
  license "MIT"

  depends_on :macos

  def install
    bin.install "reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
    assert_match "Scanned", shell_output("#{bin}/reclaim scan #{testpath} --no-app-settings")
  end
end
