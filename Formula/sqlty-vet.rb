class SqltyVet < Formula
  desc "Check raw SQL in Go code against a database schema under go vet"
  homepage "https://sqlty.kuncar.dev/"
  version "0.10.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jirikuncar/sqlty/releases/download/go/v0.10.0/sqlty-vet-darwin-arm64.tar.gz"
      sha256 "151fd5601262c7c7203c09a4940272f05c7de3f92c3427e5ab767d4e5c94caf9"
    end
    on_intel do
      url "https://github.com/jirikuncar/sqlty/releases/download/go/v0.10.0/sqlty-vet-darwin-x64.tar.gz"
      sha256 "e1e0ac2818083f6fa807a359b90ee931af7f2b37b3cfdd85c17c64ad7a63000f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jirikuncar/sqlty/releases/download/go/v0.10.0/sqlty-vet-linux-arm64.tar.gz"
      sha256 "8c3756b85f76f8204961c2d350be436d8e95039f18cf7eaf04a459d23a4e399f"
    end
    on_intel do
      url "https://github.com/jirikuncar/sqlty/releases/download/go/v0.10.0/sqlty-vet-linux-x64.tar.gz"
      sha256 "8166b8d5c7ce66e48b78f83e55404544b6457e966dad7e55ef94c236d91d1e0a"
    end
  end

  def install
    bin.install "sqlty-vet"
  end

  test do
    assert_match "sqlty-vet version", shell_output("#{bin}/sqlty-vet -V=full")
  end
end
