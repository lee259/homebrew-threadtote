class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.4.2/threadtote-0.4.2-macos-arm64.tar.gz"
  version "0.4.2"
  sha256 "17b8bc0736e22e7d701442541ea64d174cc728c58afd81ef4bed2ec686e9a273"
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
