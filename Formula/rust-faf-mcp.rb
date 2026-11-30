class RustFafMcp < Formula
  desc "Rust MCP server for FAF — 11 tools, IANA-registered format"
  homepage "https://faf.one"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.1/rust-faf-mcp-0.9.1-aarch64-apple-darwin.tar.gz"
      sha256 "353bdfd09b8f202f2cc291cf313eaa143cb61156aa75fe9371995b78c27b6e1b"
    end

    on_intel do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.1/rust-faf-mcp-0.9.1-x86_64-apple-darwin.tar.gz"
      sha256 "dbe7e9bfba0210abab436d64cefe88f7f70c3f05bd61eff92ee6f16f84f20693"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Wolfe-Jam/rust-faf-mcp/releases/download/v0.9.1/rust-faf-mcp-0.9.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6acf70bf89f4922696bee77c5b2bbf25cb9a3571e8b2b634e40618ad8f6ace7"
    end
  end

  def install
    bin.install "rust-faf-mcp"
  end

  test do
    assert_match "rust-faf-mcp #{version}", shell_output("#{bin}/rust-faf-mcp --version")
  end
end
