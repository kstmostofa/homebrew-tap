# Homebrew formula for the reclaim command. scripts/update-tap.sh fills in VERSION and SHA256 from dist/.
class Reclaim < Formula
  desc "Find and clean what developer tools leave on your Mac"
  homepage "https://reclaim.mostofa.me"
  url "https://github.com/kstmostofa/reclaim/releases/download/v1.3.0/reclaim-cli.tar.gz"
  version "1.3.0"
  sha256 "7c95cc523b8d2cebb13485f425aaddab0c0f7799f2145b11f7116ce59330bc86"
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
