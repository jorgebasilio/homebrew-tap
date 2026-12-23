# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.8"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.8/darwin-universal"
    sha256 "d545188c1b4c827645538fbebb32499f2fa68c42b0ec8022409386277d8470d9"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.8/linux-x86_64"
      sha256 "572d29a30282e261aeaac13c82a51231986b001d993ff84bf6d596194e0027df"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.8/linux-arm64"
      sha256 "ff58fd294b0fdb157a401006ce44ea3898772d8a742091defdf8a8dbdbbac822"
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
