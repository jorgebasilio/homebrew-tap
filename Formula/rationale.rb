# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.2"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.2/darwin-universal"
    sha256 "245f911fcb492f69ab237ff7db4d71ca92478223a695d8a2157ce4141e20fb50"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.2/linux-x86_64"
      sha256 "a8f3fd7f2bd9e1c8b628972af8fc7bd0f1b84a8e9c17103b36e5310be98a1658"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.2/linux-arm64"
      sha256 "58736b2c2674979071b70597e0257dae95a76c0695b36641d360eb4373389167"
    end
  end

  def install
    # The one downloaded file (named after the URL's last segment).
    binary = Dir["*"].find { |f| File.file?(f) }
    chmod 0755, binary
    bin.install binary => "rationale"
  end

  def caveats
    <<~EOS
      Homebrew installs update with Homebrew: brew upgrade rationale
      (rationale status says when a newer version exists). Next, in a repository your project lists:
        rationale init
    EOS
  end

  test do
    assert_equal "rationale-client #{version}", shell_output("#{bin}/rationale --version").strip
  end
end
