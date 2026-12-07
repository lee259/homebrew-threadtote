class Threadtote < Formula
  desc "Resume Codex and Claude Code sessions across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.4.0/threadtote-0.4.0-macos-arm64.tar.gz"
  version "0.4.0"
  sha256 "318289056cea2f383cde67e6b730221700f6e285236c7125063534f91a84a18a"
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
