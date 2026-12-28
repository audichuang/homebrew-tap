class Agentbutler < Formula
  desc "Manage the skills, MCP servers and plugins of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"
  version "0.1.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-apple-darwin.tar.gz"
      sha256 "1ad270b126d30e56b0bbe3120cf88b691db671360caf5a306eec048c6fbbfd1b"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-apple-darwin.tar.gz"
      sha256 "1e6405562261680ab16fa0b6ddad9a08cbd5376008c3e3b90fc1db2d8ba687c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bfc2bfe65c0a40dea621d62426cf35dd41616e3d8b0dd449bd119cb8baf26ce9"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1b8edaf05cbda043c506c48dce9aaa45d8d4ebee23f3e5a81285bb94bdb36ee"
    end
  end

  def install
    bin.install "agentbutler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentbutler --version")
  end
end
