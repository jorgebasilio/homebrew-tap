# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.16.3"

  on_macos do
    url "https://app.rationalehq.com/client/0.16.3/darwin-universal"
    sha256 "fb5efec291b7871724d52e5cab9f511ef8e9150248fc8c46bd2cf80078bbabe4"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.16.3/linux-x86_64"
      sha256 "e27b2f39805ac8ae84e8e3137db256c0c903f15d5c4cd2cb5d6f8980f2d2dcf9"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.16.3/linux-arm64"
      sha256 "b696358e3ba1e55cabb3a7ce6f691f2599e13a05fabdf63163874432c86ab821"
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
