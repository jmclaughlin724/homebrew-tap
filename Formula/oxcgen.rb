class Oxcgen < Formula
  desc "Verify, correct and format JS/TS edits with Oxlint, oxfmt and tsrs"
  homepage "https://jmclaughlin724.github.io/oxcgen/"
  version "0.5.3"
  license "MIT"

  on_macos do
    depends_on arch: :arm64

    on_arm do
      url "https://registry.npmjs.org/oxcgen-darwin-arm64/-/oxcgen-darwin-arm64-0.5.3.tgz"
      sha256 "ab49863bc672ba04ed0cbc8010bcab91b23b2c35cef7dfb8786646c38edb71a3"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/oxcgen-linux-arm64/-/oxcgen-linux-arm64-0.5.3.tgz"
      sha256 "7f1bb4445fe674af656b89afac1a542f3544d6d7fc5a0176a4dd9fe7fc6f18e8"
    end

    on_intel do
      url "https://registry.npmjs.org/oxcgen-linux-x64/-/oxcgen-linux-x64-0.5.3.tgz"
      sha256 "3bce4b30a5dfc40adbd0762b8e3feb2eb235cae0f7646eb900ea76ecce9d13e8"
    end
  end

  def install
    bin.install Dir["native/bin/oxcgen-*"].fetch(0) => "oxcgen"
    prefix.install Dir["native/*-{LICENSE,NOTICE}"]
  end

  test do
    assert_match "oxcgen #{version} (native-rust)", shell_output("#{bin}/oxcgen --version")
  end
end
