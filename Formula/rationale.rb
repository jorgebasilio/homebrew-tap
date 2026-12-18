# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.7"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.7/darwin-universal"
    sha256 "6631d516b8b3833f0a59103055829538c16ab676eb502f67aee178416bcc3621"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.7/linux-x86_64"
      sha256 "214510c2c8af3060b6deacc9954468c3b514db3ec8a5b5ff10ee5f8377715524"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.7/linux-arm64"
      sha256 "5012435b56b4290c56fcfc77e8c81564817565316c77a2902b6771b60d08d324"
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
