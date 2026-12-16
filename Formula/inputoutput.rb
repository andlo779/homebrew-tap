class Inputoutput < Formula
  desc "Terminal chat client for OpenAI-compatible AI models"
  homepage "https://github.com/andlo779/inputoutput"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.4.0/inputoutput-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "2282051901da625e311053f0f51bf93e0a42b0b42f5726fe317a929b62b40c1d"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.4.0/inputoutput-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "47e8de52b311dc1017ec96f46bd4912b4fba6c77596f7bf98779ddf24693e0f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.4.0/inputoutput-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "91cae6adff33e3d4cb410fb075cceb411d41ea48313b87ad1f92af957dc7dd64"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.4.0/inputoutput-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4e6717727b585e0879616bf40ad42e87524fa769fdb31249302a194170a1c4d"
    end
  end

  def install
    bin.install "inputoutput"
  end

  test do
    assert_match "inputoutput #{version}", shell_output("#{bin}/inputoutput --version")
  end
end
