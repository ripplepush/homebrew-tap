# Written by Ripple's release workflow; changes here are replaced on the next release.
class Ripple < Formula
  desc "Ripple (ripple.do) CLI: send notifications from scripts and read your messages"
  homepage "https://ripple.do/docs/cli"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://github.com/ripplepush/cli/releases/download/v0.5.1/ripple-darwin-arm64.tar.gz"
      sha256 "66b3258fceefaab790a1ddd0465a42696ed26b8ffa30c4c69f83fb32048c90c3"
    end
    on_intel do
      url "https://github.com/ripplepush/cli/releases/download/v0.5.1/ripple-darwin-x64.tar.gz"
      sha256 "32a99db4204d511343ee9c61f07c950b213aeabdda123ce3bd3908695cb50ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ripplepush/cli/releases/download/v0.5.1/ripple-linux-arm64.tar.gz"
      sha256 "a63c942d77d310413bdf78da1ec2c97c9e1d3099401cdf4071b304db0940aa89"
    end
    on_intel do
      url "https://github.com/ripplepush/cli/releases/download/v0.5.1/ripple-linux-x64.tar.gz"
      sha256 "25e015e81933af709caf83ba438afb17da699a3a878c55afc434cbf70fbbda33"
    end
  end

  def install
    bin.install "ripple"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/ripple --version").strip
  end
end
