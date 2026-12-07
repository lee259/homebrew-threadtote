class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.4.1/threadtote-0.4.1-macos-arm64.tar.gz"
  version "0.4.1"
  sha256 "0fe18753a3eb925f17542d923006c53685156e1f62ef3962066660bd4a178687"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :big_sur

  def install
    bin.install "threadtote"
  end

  test do
    assert_equal "threadtote #{version}", shell_output("#{bin}/threadtote --version").strip
  end
end
