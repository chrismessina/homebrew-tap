class Rx < Formula
  include Language::Node::Shebang

  desc "Checks for building and shipping Raycast extensions"
  homepage "https://github.com/chrismessina/raycast-harness"
  url "https://registry.npmjs.org/@chrismessina/raycast-harness/-/raycast-harness-0.8.2.tgz"
  sha256 "9f3028db3b004c6f328cb7d8736895dced85e77042422690da22134efe5eeaf7"
  license "Apache-2.0"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    # Run on Homebrew's Node, not whichever `node` is first on PATH (nvm, fnm, Volta).
    rewrite_shebang detected_node_shebang, libexec/"lib/node_modules/@chrismessina/raycast-harness/bin/rx.mjs"
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/rx --version").strip
    assert_match "Usage: rx <command>", shell_output("#{bin}/rx --help")
  end
end
