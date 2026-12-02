class LoopholeCli < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/loophole-ai/cli"
  version "1.2.4"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-arm64/-/cli-darwin-arm64-1.2.4.tgz"
      sha256 "3ae266704a790a9295516365075f15e1346ac4254c7f8d30342f05a457cb3edf"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-x64-baseline/-/cli-darwin-x64-baseline-1.2.4.tgz"
      sha256 "c4344976420c6c37e8e61dee1e7d8c9b7a2e8da505fd056d66a9e550f16e5c32"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-arm64/-/cli-linux-arm64-1.2.4.tgz"
      sha256 "47a3173ca32323f20b9c7060779ff56ec6abb7092a14f3d498143b8583f6a1d6"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-x64-baseline/-/cli-linux-x64-baseline-1.2.4.tgz"
      sha256 "e13695f58ee168f2b23f4c113c7437c4cde3226bdf8981db5a131e1f6117e4bf"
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
