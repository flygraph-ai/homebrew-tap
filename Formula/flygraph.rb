class Flygraph < Formula
  desc "Command-line interface for flygraph-core"
  homepage "https://github.com/flygraph-ai/flygraph-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph-cli/releases/download/v0.2.0/flygraph-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f12259a7b6e04150f29b1038a38da29e534399a3ac8c7f34d58f537c173029ba"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph-cli/releases/download/v0.2.0/flygraph-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "8031115fec1d6ecd60f8e75052991a98d42e1f4f2f6d61be9bb5f9d884acd72b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/flygraph-ai/flygraph-cli/releases/download/v0.2.0/flygraph-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "408353c70bebae92e30989b4732ebe616c38b02cc81e91057d155c327560f5fa"
    end
    on_intel do
      url "https://github.com/flygraph-ai/flygraph-cli/releases/download/v0.2.0/flygraph-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a0566ec5cd2ddcdc578b1db87f1182663d535a23d16cc7063c7ee0e0c7a2e72"
    end
  end

  def install
    bin.install "flygraph"
    doc.install "README.md"
    prefix.install "LICENSE"
  end

  test do
    assert_equal "flygraph #{version}", shell_output("#{bin}/flygraph --version").strip
    assert_equal '{"path":".flygraph/flygraph.db"}', shell_output("#{bin}/flygraph init").strip
    assert_path_exists testpath/".flygraph/flygraph.db"
    assert_equal '{"last_recorded_at":0}', shell_output("#{bin}/flygraph store clock").strip
  end
end
