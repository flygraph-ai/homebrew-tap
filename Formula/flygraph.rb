class Flygraph < Formula
  desc "Command-line interface for flygraph-core"
  homepage "https://github.com/flygraph-ai/flygraph"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v3.0.0/flygraph-v3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e34e28904bd7301c793656356fa8b18fdf98692d66c6f1a26fa157d6c58e8d1"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v3.0.0/flygraph-v3.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "663209b2e94d1326e9a5c3ab49575b0c5cd529a49e56d09d630abe879950b336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v3.0.0/flygraph-v3.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "70472d4447719972fbd5c4b5f503636a6d7f31c41763b19b58e3f444e15dac96"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v3.0.0/flygraph-v3.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ff09a63212499356fafe74d0b4abb0d8766c64ed86db2296df597f84f13df616"
    end
  end

  def install
    bin.install "flygraph"
    doc.install "README.md"
    prefix.install "LICENSE"
  end

  test do
    version_json = JSON.parse(shell_output("#{bin}/flygraph --version"))
    assert_equal true, version_json["ok"]
    assert_equal "flygraph", version_json["name"]
    assert_equal version.to_s, version_json["version"]

    init_json = JSON.parse(shell_output("#{bin}/flygraph --now 1000 init"))
    assert_equal true, init_json["ok"]
    assert_equal "#{testpath}/.flygraph", init_json["dir"]
    assert_equal 1, init_json["lastId"]
    assert_equal 1000, init_json["lastTime"]
    assert_equal 2, init_json["formatVersion"]
    assert_path_exists testpath/".flygraph/log"

    clock_json = JSON.parse(shell_output("#{bin}/flygraph --now 1000 clock"))
    assert_equal true, clock_json["ok"]
    assert_equal 1000, clock_json["now"]
    assert_equal 1000, clock_json["effectiveTime"]
    assert_equal 1000, clock_json["lastTime"]
  end
end
