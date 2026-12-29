class Agentbutler < Formula
  desc "Manage the skills, MCP servers and plugins of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"
  version "0.1.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-apple-darwin.tar.gz"
      sha256 "6822331723f6ce8ab7867803c0d7331acfa6cefe97ece1b628b02823c36dfb6a"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-apple-darwin.tar.gz"
      sha256 "6893955fb7e61bbea40c61cf45bd2f520b8c6a60130938eeb160ba38601cdf3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "246f2ff4b2f5e2f18949d824898e7f3ffce5d1e3631eea8fd4b1871b86098a5d"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d954c13f6b6f9634c20624031504887d9b621d55165d200a8cf68109151bfad5"
    end
  end

  def install
    bin.install "agentbutler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentbutler --version")
  end
end
