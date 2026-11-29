# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.16.2"

  on_macos do
    url "https://app.rationalehq.com/client/0.16.2/darwin-universal"
    sha256 "6b98d78837a75e3217484f129be528c50d855cb7bc935f31f6d540d6f8cb5eb1"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.16.2/linux-x86_64"
      sha256 "6a9c059238ed81f6c9eb540546763caec6a526fb001328cbbc1b91bb2b2ec349"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.16.2/linux-arm64"
      sha256 "7153e6e2fe9b8df4d4fe5c9cc3c556163deb48a8d99d53f33ebeb645554fec42"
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
