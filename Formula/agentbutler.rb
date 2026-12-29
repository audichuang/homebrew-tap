class Agentbutler < Formula
  desc "Manage the skills, MCP servers and plugins of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"
  version "0.1.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-apple-darwin.tar.gz"
      sha256 "ecf0c1fbe5aafbdee867fde6ee21f2c732f8a2a5fa9d73601b1f60dddba6c8a8"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-apple-darwin.tar.gz"
      sha256 "9ff06665464ad21cdb073b7bc9565be300ef1779a2968ac1fc80ffc6c277b1ce"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73e3467726e594cb9632f0fd6b7a3f5eb68139bfa1593c88b28c39ad0cbde517"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e414d5213210218945a1b51326be97e9e43d3ece07920446818d8531c1124035"
    end
  end

  def install
    bin.install "agentbutler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentbutler --version")
  end
end
