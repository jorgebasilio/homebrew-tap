# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.16.4"

  on_macos do
    url "https://app.rationalehq.com/client/0.16.4/darwin-universal"
    sha256 "8fef3a44815f35216813d2eda33404a40ec3544af118e9c0007cf39dc9b82e67"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.16.4/linux-x86_64"
      sha256 "703016fc5e4b40ed1045e3bd8afd7414a1cee85b5b6377f0b644cc6c618570ea"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.16.4/linux-arm64"
      sha256 "6be00c4edf14f7f1bb1d7a6f3c7f61ff8436a9678f858bbcffa7deef63f47a8f"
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
