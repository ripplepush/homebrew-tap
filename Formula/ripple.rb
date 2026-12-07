# Written by Ripple's release workflow; changes here are replaced on the next release.
class Ripple < Formula
  desc "Send notifications from scripts and read your messages"
  homepage "https://ripple.do/docs/cli"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/ripplepush/cli/releases/download/v0.6.0/ripple-darwin-arm64.tar.gz"
      sha256 "b5cb573ee07b06768862f72dd187c8e08bc4e957c3d7934c3b3affbdf1a75388"
    end
    on_intel do
      url "https://github.com/ripplepush/cli/releases/download/v0.6.0/ripple-darwin-x64.tar.gz"
      sha256 "d0ffd40ee1da1ba1478630971419cf6e9a0b40026c9d685c008769ffd7f7ab55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ripplepush/cli/releases/download/v0.6.0/ripple-linux-arm64.tar.gz"
      sha256 "103a86a7102b772bdd7f055daf7cc4a7ba39721b5d5de4bc73bb55443f02a01a"
    end
    on_intel do
      url "https://github.com/ripplepush/cli/releases/download/v0.6.0/ripple-linux-x64.tar.gz"
      sha256 "6328c25d486dcdae191af73451d83bb68c65b2e2d666e82cf75c4106bd2c461f"
    end
  end

  def install
    bin.install "ripple"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ripple --version").strip
  end
end
