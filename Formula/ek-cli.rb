# Source of truth for the Homebrew formula. dist.sh seeds it into
# antavik/homebrew-apps (Formula/ek-cli.rb) at the first release and rewrites
# the url, version and sha256 lines at every release. Later edits to anything
# else here have to be copied to the tap by hand.
class EkCli < Formula
  desc "Manage macOS Calendar events and Reminders from scripts and AI agents"
  homepage "https://github.com/antavik/ek-cli"
  url "https://github.com/antavik/ek-cli/releases/download/v2.0.0/ek-cli_2.0.0_darwin_universal.tar.gz"
  version "2.0.0"
  sha256 "e35dc29296738679d2580fb2e3f905a872755746ca1a5f421ecdb71aa1062aee"
  license "MIT"

  depends_on macos: :sequoia

  def install
    bin.install "ek-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ek-cli --version")
  end
end
