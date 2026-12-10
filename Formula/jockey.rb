class Jockey < Formula
  desc "TUI that orchestrates Codex, Claude Code and Grok coding agents"
  homepage "https://github.com/lorenzopi/jockey"
  url "ssh://git@github.com/lorenzopi/jockey.git",
      using:    :git,
      tag:      "v0.2.0",
      revision: "943ef5d9b04f9f09d003b3e52d9542073634b8dd"
  license "MIT"
  head "https://github.com/lorenzopi/jockey.git", branch: "main"

  depends_on "rust" => :build
  depends_on "gh"
  depends_on "python@3.14"

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "--reviewer", shell_output("#{bin}/jockey review --help")
    assert_match "Usage: jockey", shell_output("#{bin}/jockey --help")
  end
end
