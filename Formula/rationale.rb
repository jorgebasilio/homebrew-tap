# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.5"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.5/darwin-universal"
    sha256 "393bedaae0a48b8345de8c3e6f1b64e4305b94b4617e9f2836929e7a27fde859"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.5/linux-x86_64"
      sha256 "14b5186ba57e015875ee9e85ecd66f61fa427bc3f2662afa0b65be487e5cffda"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.5/linux-arm64"
      sha256 "5aeea0286a232026aff30108beabb79545ca83e0ce11978390760ddaff978351"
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
