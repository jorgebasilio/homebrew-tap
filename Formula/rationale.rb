# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.16.1"

  on_macos do
    url "https://app.rationalehq.com/client/0.16.1/darwin-universal"
    sha256 "668f674ca1b047c11e99f02775ea2dded63fdf752b297175aa8a6d4b97b076cc"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.16.1/linux-x86_64"
      sha256 "e8599718ed3be0f8d995107b6a1c179d74132906d46ab81811b6834056c848f8"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.16.1/linux-arm64"
      sha256 "6bcc12173d4f6036c972c171505f857676543222453ef5999294800801218996"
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
