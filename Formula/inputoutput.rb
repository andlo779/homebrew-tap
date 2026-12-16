class Inputoutput < Formula
  desc "Terminal chat client for OpenAI-compatible AI models"
  homepage "https://github.com/andlo779/inputoutput"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.3.0/inputoutput-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b98b604486278914258d66e840fed7a07bfed3c723cbf25e19d9f1749a40b28"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.3.0/inputoutput-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f9c4c096e8a632b20233e857cdad3a285773af2f39ee1b5dac357dcd446e0cdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.3.0/inputoutput-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e5f5fd064b15ad3f337f9494b125ffcb034b5ee51320a1388fed0e3e1bb6a345"
    end
    on_intel do
      url "https://github.com/andlo779/inputoutput/releases/download/v0.3.0/inputoutput-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6f156fc3d8cdd44abfd15d10de99c95e517805e5efe8924a20701f33434ff947"
    end
  end

  def install
    bin.install "inputoutput"
  end

  test do
    assert_match "inputoutput #{version}", shell_output("#{bin}/inputoutput --version")
  end
end
