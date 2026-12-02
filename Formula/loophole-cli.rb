class LoopholeCli < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/loophole-ai/cli"
  version "1.2.5"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-arm64/-/cli-darwin-arm64-1.2.5.tgz"
      sha256 "24ef9038647506225be18ead91ecd724952327cbf14462ffbde2eeb0e1603cd8"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-x64-baseline/-/cli-darwin-x64-baseline-1.2.5.tgz"
      sha256 "94b61c79b9709c94be5ece4e356349ec6a32ade133253ef109128015be5a3264"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-arm64/-/cli-linux-arm64-1.2.5.tgz"
      sha256 "fc7b214fd9b25b7023d6915e827589038de4f6d9427fdfea4335559e545fa787"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-x64-baseline/-/cli-linux-x64-baseline-1.2.5.tgz"
      sha256 "8a092ab2ff78c37459c82f634b75b26637a481862c343cd61abddae84ef24d4c"
    end
  end

  def install
    if File.exist?("package/bin/loophole-cli")
      bin.install "package/bin/loophole-cli" => "loophole-cli"
    else
      bin.install "loophole-cli"
    end
    bin.install_symlink "loophole-cli" => "lhc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/loophole-cli --version")
  end
end
