# Written by bin/release in jorgebasilio/rationale-client; do not edit by hand.
class Rationale < Formula
  desc "Rationale local client: your agents' decisions, captured and brought back at the moment of change"
  homepage "https://rationalehq.com"
  version "0.18.0"

  on_macos do
    url "https://app.rationalehq.com/client/0.18.0/darwin-universal"
    sha256 "7d1ec0204f6b636027edc1ed70f8c670634610f9924ecee5d66adb7944f0ac44"
  end

  on_linux do
    on_intel do
      url "https://app.rationalehq.com/client/0.18.0/linux-x86_64"
      sha256 "ab1a7e6355789ccc876477a0c1ea9b1869c166272cf9fb983de1bb21f4da3b17"
    end
    on_arm do
      url "https://app.rationalehq.com/client/0.18.0/linux-arm64"
      sha256 "4014c51e63344e83534661ae75326d48fb8bcc5db985b52dba74162460d8bef6"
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
