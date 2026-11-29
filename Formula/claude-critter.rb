class ClaudeCritter < Formula
  desc "Pixel critter in the menu bar and Touch Bar showing what Claude Code is doing"
  homepage "https://github.com/abhisheksharm-3/claude-critter"
  url "https://github.com/abhisheksharm-3/claude-critter/archive/refs/tags/v1.5.3.tar.gz"
  sha256 "7345452d9ffcec21ebd1110d0f9d0d6e096d15d46f0ba192c0587886127ec9c6"
  license "MIT"

  depends_on "jq"
  depends_on :macos

  def install
    system ENV.cc, "-fobjc-arc", "-O2", "-Wno-deprecated-declarations",
           "-framework", "AppKit", "-framework", "QuartzCore", "-framework", "IOKit",
           "-o", "claude-critter", "src/main.m"
    bin.install "claude-critter"
    bin.install Dir["bin/*"]
  end

  def caveats
    <<~EOS
      Wire it into Claude Code and start it at login:
        claude-critter-setup

      Before uninstalling, remove the wiring:
        claude-critter-setup uninstall
    EOS
  end

  test do
    assert_predicate bin/"claude-critter", :executable?
    system "sh", "-n", bin/"claude-critter-setup"
    system "sh", "-n", bin/"claude-critter-permission"
  end
end
