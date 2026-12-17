# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.4"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.4/darwin-universal"
    sha256 "36c8bb9224bc92ad91ad210b829fba59bfaec31f6efb15aa287acf4c27ef0332"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.4/linux-x86_64"
      sha256 "21a2922114c1c0150de778f0df55b54215caef5e565c4761fe163bc13fc58436"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.4/linux-arm64"
      sha256 "a233732d5a7f46bb208e57ca5875e5c418bdd9e71b425eabecd6553433b19ccf"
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
