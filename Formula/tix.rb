class Tix < Formula
  desc "Task management for humans and LLM agents"
  homepage "https://tix.red"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/Heliopsy/tix/releases/download/v0.72.0/tix_0.72.0_darwin_arm64.tar.gz"
      sha256 "99176e3c2216143531fa4399323c9949b78196cd3dfdbe21dff8c7cab1a3f7b5"
    end
    on_intel do
      url "https://github.com/Heliopsy/tix/releases/download/v0.72.0/tix_0.72.0_darwin_amd64.tar.gz"
      sha256 "b0d3b6cec94a3f07658fbec18af89249c0593acfc4241998846141551e61d754"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Heliopsy/tix/releases/download/v0.72.0/tix_0.72.0_linux_arm64.tar.gz"
      sha256 "630d7dd0d00be11d973a55ecf5f91dbdbd45f1e74bbbdf85f43c8bffccfdd6f0"
    end
    on_intel do
      url "https://github.com/Heliopsy/tix/releases/download/v0.72.0/tix_0.72.0_linux_amd64.tar.gz"
      sha256 "81f725800ab70ff538ce360ae4708bf4401ab2ae15b9c94a45ecc98cfd91b5fa"
    end
  end

  def install
    bin.install "tix"
    generate_completions_from_executable(bin/"tix", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tix version")
  end
end
