class Threadtote < Formula
  desc "Resume Codex sessions and Git workspaces across devices"
  homepage "https://github.com/lee259/threadtote"
  url "https://github.com/lee259/threadtote/releases/download/v0.2.0/threadtote-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "8a5efc7a171f4170bbc7e14537d799ca41d151edf6ad6b12fb76a21bc630c6ae"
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
