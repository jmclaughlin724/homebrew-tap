class AstCodemap < Formula
  desc "Local AST import graph, blast radius, tests, CODEOWNERS & git history for AI"
  homepage "https://jmclaughlin724.github.io/ast-codemap"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jmclaughlin724/ast-codemap/releases/download/v#{version}/codemap-aarch64-apple-darwin.tar.gz"
      sha256 "e615d61e35fc06619e27d9325706f736476f0ab0358e798ff8e853e7e63c7f30"
    else
      url "https://github.com/jmclaughlin724/ast-codemap/releases/download/v#{version}/codemap-x86_64-apple-darwin.tar.gz"
      sha256 "9967419115b36753c6b48d98bdfcfc661477b07ca4a86c53afa1c5ecf6d8d9bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jmclaughlin724/ast-codemap/releases/download/v#{version}/codemap-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "14402f902addc4fd5f83f898d4e78b80c30e074ca61408a92558e5766974592b"
    else
      url "https://github.com/jmclaughlin724/ast-codemap/releases/download/v#{version}/codemap-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3b15fd7f4ec67507ab11b1d712c314b943e5e7409f062311c2244551edecc544"
    end
  end

  def install
    bin.install "codemap"
  end

  test do
    assert_match "codemap #{version}", shell_output("#{bin}/codemap --version")
  end
end
