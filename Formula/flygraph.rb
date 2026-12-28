class Flygraph < Formula
  desc "Command-line interface for flygraph-core"
  homepage "https://github.com/flygraph-ai/flygraph"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v2.2.1/flygraph-v2.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "d1f8450ff4f4ef80fd30128b3acb760fe99138c45149db16230c10fed7fe81b4"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v2.2.1/flygraph-v2.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "d079a459ef401d05aff335cfcd4083fc5301ebf169abad803b18b210265dfe1a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v2.2.1/flygraph-v2.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e548b3a3bfefa23b27f77853198bf041520163c7229f3f08b505e9721966542c"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph/releases/download/v2.2.1/flygraph-v2.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e495e3b7415469a2860ce65bd9e39806e20957e0423b810df686148d85269992"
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
