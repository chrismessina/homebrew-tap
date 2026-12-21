class Rx < Formula
  include Language::Node::Shebang

  desc "Checks for building and shipping Raycast extensions"
  homepage "https://github.com/chrismessina/raycast-harness"
  url "https://registry.npmjs.org/@chrismessina/raycast-harness/-/raycast-harness-0.8.3.tgz"
  sha256 "b34dcbed8ee4cf12f23d7fa576f2d7ae5b52624e27a6030e10cb32e93fb6b6af"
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
