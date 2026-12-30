class Agentbutler < Formula
  desc "Manage the skills, MCP servers and plugins of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"
  version "0.1.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-apple-darwin.tar.gz"
      sha256 "8a1b159f7085b4667f8c7bc4d2b08852954e6ef92c6747c5c0e62d97417fbd83"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-apple-darwin.tar.gz"
      sha256 "e173fd9674fa81fb6689ca20cef812af0e43c09390076b7846722dce2cb84d25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a65186506b2fa1d446809fc7e222335cf7d904ae04313ce12aae519cab8a8a8e"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "caa1032c820fd9a68741e774e36af50d498418f5141a4861846ee61315a7fb10"
    end
  end

  def install
    bin.install "agentbutler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentbutler --version")
  end
end
