class Sqlty < Formula
  desc "Type checker and linter for raw SQL in Python"
  homepage "https://sqlty.kuncar.dev/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@sqlty/cli-darwin-arm64/-/cli-darwin-arm64-0.10.0.tgz"
      sha256 "3e9fb34f87f2d6c49001b0617a6b5ad98bbe9b8b305d18d2033328f6a129e5cb"
    end
    on_intel do
      url "https://registry.npmjs.org/@sqlty/cli-darwin-x64/-/cli-darwin-x64-0.10.0.tgz"
      sha256 "4a2b6d7c2ff9c85e75086c8448cf20a3fd1a8419dfbb74de79f0b32750f95f06"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@sqlty/cli-linux-arm64/-/cli-linux-arm64-0.10.0.tgz"
      sha256 "4e46c91b83e8377ce7e9ab67ea934ec51617d79d3ee1ae76972c7f46b8f94a9f"
    end
    on_intel do
      url "https://registry.npmjs.org/@sqlty/cli-linux-x64/-/cli-linux-x64-0.10.0.tgz"
      sha256 "9f249797a2b5548a8b75f5243ee8dbc16761eb32429654d6f9fd76d96c08ab4f"
    end
  end

  def install
    bin.install "bin/sqlty"
  end

  test do
    assert_equal "sqlty #{version}\n", shell_output("#{bin}/sqlty version")
  end
end
