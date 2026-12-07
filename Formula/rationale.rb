# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.17.0"

  on_macos do
    url "https://app.rationalehq.com/client/0.17.0/darwin-universal"
    sha256 "a28a123d20b2e85ae16213f00559c229e855cb387a6460bed57f563aa82ae113"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.17.0/linux-x86_64"
      sha256 "bfcc55d950443da3e521f32e616bfd089069aad5dccbba6d130ed29fcbf62d98"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.17.0/linux-arm64"
      sha256 "2c1dfada507dc139938d9a203e3e5ab6d21ac9ed7ca399b92ec291b78aa5b390"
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
