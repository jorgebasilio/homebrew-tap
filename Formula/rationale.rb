# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.1"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.1/darwin-universal"
    sha256 "6c35928f1a178374d840eeea2a80e880068e9bec51c4431bb50801924a6a9328"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.1/linux-x86_64"
      sha256 "0c38e4e26204964d95487f1b8cc5345b150dcaa9abe9ca4838664c961f2f6483"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.1/linux-arm64"
      sha256 "e9f94826bd775e54c8e03b4e09a7e6a1a25a5bd56c1e8e8a4f3dd1ae285d2f68"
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
