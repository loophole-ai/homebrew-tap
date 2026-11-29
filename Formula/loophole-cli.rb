class LoopholeCli < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/loophole-ai/cli"
  version "1.2.3"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-arm64/-/cli-darwin-arm64-1.2.3.tgz"
      sha256 "d57279ef2493dea8fe668f8caa1c61a478065ff5cf9e43b34a04783fbc03b496"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-x64-baseline/-/cli-darwin-x64-baseline-1.2.3.tgz"
      sha256 "19e8ce779920c66e9613a1ac67679427d7def647c414c4feb481a013b235c45c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-arm64/-/cli-linux-arm64-1.2.3.tgz"
      sha256 "57f75c91d30a7cddd13a2edfbbe61f05802674257eba4c052705981e9400c5f4"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-x64-baseline/-/cli-linux-x64-baseline-1.2.3.tgz"
      sha256 "e9baba4a4fc545f6b752eddcd5ff1466bff58de3513f8766eade80534bdd0e8c"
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
