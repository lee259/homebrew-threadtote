class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.4.3/threadtote-0.4.3-macos-arm64.tar.gz"
  version "0.4.3"
  sha256 "a3bb6a6e4deafa760bf73dece671e8c5087cffee70945ae713c71fb583396961"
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
