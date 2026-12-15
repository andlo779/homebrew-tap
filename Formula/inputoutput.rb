class Inputoutput < Formula
  desc "Terminal chat client for OpenAI-compatible AI models"
  homepage "https://github.com/andlo779/inputoutput"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.2.0/inputoutput-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "28c8dab179200c1a2909c28a916d3f8f0d2e750ca5d4f917d0d7767fc5ada6d5"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.2.0/inputoutput-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f57f73c6389d5faed4a28e904757c726bc9b3d3fe28d56cb54eb21b8e57a30e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.2.0/inputoutput-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e497bc75fcdfcf199398c2b4f3161524ae933ecdf553969770a0bfdb55cd3280"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.2.0/inputoutput-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f7eb1536e69df5564381d8f9ac49dff6f41f7ca630dc451fa38640e2e788979"
    end
  end

  def install
    bin.install "inputoutput"
  end

  test do
    assert_match "inputoutput #{version}", shell_output("#{bin}/inputoutput --version")
  end
end
