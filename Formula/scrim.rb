class Scrim < Formula
  desc "Keeps secret values away from LLM providers while AI agents keep working"
  homepage "https://heliopsy.cc/scrim/"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Heliopsy/scrim/releases/download/v3.1.0/scrim_3.1.0_darwin_arm64.tar.gz"
      sha256 "9530b4f6420bde5e9385f2ea365fe4942a1bc2e9b59ff900e6fba7505e61bdf9"
    end
    on_intel do
      url "https://github.com/Heliopsy/scrim/releases/download/v3.1.0/scrim_3.1.0_darwin_amd64.tar.gz"
      sha256 "0cc1bcb4af646b656e98113f10d650a9df079adca7032141c0f51c12b11e5a55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Heliopsy/scrim/releases/download/v3.1.0/scrim_3.1.0_linux_arm64.tar.gz"
      sha256 "7b5910fef0d15524abb79616e3ee6461bbd6c1f1ca7735ba85f3270fcc795f07"
    end
    on_intel do
      url "https://github.com/Heliopsy/scrim/releases/download/v3.1.0/scrim_3.1.0_linux_amd64.tar.gz"
      sha256 "43f0cffaefb97984715095f7fc135006ce7722e3fabbaaeb419821fc72a34ba6"
    end
  end

  def install
    bin.install "scrim"
    generate_completions_from_executable(bin/"scrim", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/scrim version")
  end
end
