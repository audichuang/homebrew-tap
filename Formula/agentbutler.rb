class Agentbutler < Formula
  desc "Manage the skills, MCP servers and plugins of AI coding agents"
  homepage "https://github.com/audichuang/agentbutler"
  version "0.1.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-apple-darwin.tar.gz"
      sha256 "6c05b9e3cd943157d46e305a74e8fc54ad763333abf73ebaefe8ac7699f39038"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-apple-darwin.tar.gz"
      sha256 "d5f0493f28f21dea4cc257e9bd84de0bf63f371498770836de1a3d393fc0ed96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "632df9a684c1878cee6ed70c094210ec2a1f90c7ce47913f9417bf4b49502ead"
    end
    on_intel do
      url "https://github.com/audichuang/agentbutler/releases/download/v#{version}/agentbutler-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b6754152486ff6f0176497739f688db6b84f36a5083d28843f38a5c4040bb4dd"
    end
  end

  def install
    bin.install "agentbutler"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agentbutler --version")
  end
end
