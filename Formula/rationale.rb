# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.6"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.6/darwin-universal"
    sha256 "0f337b2c85e39bb45a3c92df150bc629e106a51345446cc17954d1ab35591a62"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.6/linux-x86_64"
      sha256 "a9ee5febae772983b990ee9652b5666e14a8211d6f7177bb43514793e6edcfc4"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.6/linux-arm64"
      sha256 "db2a297159b4e4a9e220d203a1ef4591c040cc0a8d137a114a122e9eed5262c4"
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
