class SlashTokens < Formula
  desc "Know what an LLM call will cost before you make it, and prove what you saved"
  homepage "https://github.com/Wolfe-Jam/slash-tokens"
  url "https://registry.npmjs.org/slash-tokens/-/slash-tokens-1.8.2.tgz"
  sha256 "da089941e2079ff260e23433c00ef055a76ee93422a0b1e8cc245ef7656c591b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *Language::Node.std_npm_args(libexec)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slash-tokens --version")
    # A real quote, offline: price a short prompt and get a decision.
    output = shell_output("#{bin}/slash-tokens quote --model claude-sonnet --text 'hello world' --json")
    assert_match '"action": "go"', output
  end
end
