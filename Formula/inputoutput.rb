class Inputoutput < Formula
  desc "Terminal chat client for OpenAI-compatible AI models"
  homepage "https://github.com/andlo779/inputoutput"
  version "0.5.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.5.0/inputoutput-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "5618d908c54a6fa2a49cb4976d2d3b66e8bf517987f61dd6de773300e8e13ace"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.5.0/inputoutput-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b9e26e261019689f99587b2ed0bf5c89e3c16ecba233b6d5fcd46f0863a3a37b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.5.0/inputoutput-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a2f2372b91d55ec92f029afb4f7d7425a534fb69c6d71229e663d6fab5456095"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.5.0/inputoutput-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f67a5c9b6e549fc5009859c3f7bada04f7a49b0415f0a7de9efeb7400e16094f"
    end
  end

  def install
    bin.install "inputoutput"
  end

  test do
    assert_match "inputoutput #{version}", shell_output("#{bin}/inputoutput --version")
  end
end
