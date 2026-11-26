class LoopholeCli < Formula
  desc "AI coding agent for the terminal"
  homepage "https://github.com/loophole-ai/cli"
  version "1.2.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-arm64/-/cli-darwin-arm64-1.2.1.tgz"
      sha256 "2f2a0b5ac974e8fa697bad6d74fe481c30b9b2c5a6635321b419ec4f9ae433e3"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-darwin-x64-baseline/-/cli-darwin-x64-baseline-1.2.1.tgz"
      sha256 "5faee310922481334fd5c17a522201cb9740123f1787bb180406b55ba7a804f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-arm64/-/cli-linux-arm64-1.2.1.tgz"
      sha256 "8c8ce48125ee676d253d7995b9c0013551320696a077678579ff2dfed3b3e9dd"
    else
      url "https://registry.npmjs.org/@loophole-ai/cli-linux-x64-baseline/-/cli-linux-x64-baseline-1.2.1.tgz"
      sha256 "706735720a24c50789e1b0aee7117e4cabf59eb6a50189ee9ec513a145de5f93"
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
