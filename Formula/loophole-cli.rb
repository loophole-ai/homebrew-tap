class LoopholeCli < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/loophole-ai/cli"
  version "1.2.2"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-arm64/-/cli-darwin-arm64-1.2.2.tgz"
      sha256 "bf0780417b6a0377ccbd4eeae4c259f569f9214c12d406f63e1412243e1884a4"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-x64-baseline/-/cli-darwin-x64-baseline-1.2.2.tgz"
      sha256 "40e421140dce65746c54f092b1c4d83ad12947e5f990228e8017ff83997609a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-arm64/-/cli-linux-arm64-1.2.2.tgz"
      sha256 "ad570ae723cd7c983ac17e26086be9ab2c825e7d2cb16d4294140a682b887811"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-x64-baseline/-/cli-linux-x64-baseline-1.2.2.tgz"
      sha256 "8d64faf8fdfeb6fffb2f12bc6357e3f7df980f9894a8ee0ff5d2fd46a677b7b2"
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
