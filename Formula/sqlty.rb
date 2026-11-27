class Sqlty < Formula
  desc "Type-safe raw SQL for Python: row and parameter types from your SQL and schema"
  homepage "https://sqlty.kuncar.dev/"
  version "0.9.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@sqlty/cli-darwin-arm64/-/cli-darwin-arm64-0.9.0.tgz"
      sha256 "3eb411f0a94f87a97eb0bff399ff67c76c9141c0961f21f57736173be6309a0a"
    end
    on_intel do
      url "https://registry.npmjs.org/@sqlty/cli-darwin-x64/-/cli-darwin-x64-0.9.0.tgz"
      sha256 "560fcf451fb08be65198993260649cb9a842d23cf68d03dd3b81d76568017ce2"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@sqlty/cli-linux-arm64/-/cli-linux-arm64-0.9.0.tgz"
      sha256 "187ad1b8bb14061ebdd395e8f3e2b5b19ba696090523d3df3ce54b6ea48d912d"
    end
    on_intel do
      url "https://registry.npmjs.org/@sqlty/cli-linux-x64/-/cli-linux-x64-0.9.0.tgz"
      sha256 "57338e9af25547bcad88b60f83fe33fb011b2e6c5228e0e4ea385449e2ccac6d"
    end
  end

  def install
    bin.install "bin/sqlty"
  end

  test do
    assert_equal "sqlty #{version}\n", shell_output("#{bin}/sqlty version")
  end
end
