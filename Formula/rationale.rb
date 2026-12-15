# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.3"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.3/darwin-universal"
    sha256 "093183e38407201abd218a633ce7525b19a5d7a0066fb9b1c91d52932db0c481"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.3/linux-x86_64"
      sha256 "0100b3a0b8a281f157b0ae404b672426b2b85a65dd5487f3617b15b02a0d5e26"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.3/linux-arm64"
      sha256 "8a0bbf6875b28504775d4595dfc368a08c8d3b4a7d674b2086c12c4a661e3bc0"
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
