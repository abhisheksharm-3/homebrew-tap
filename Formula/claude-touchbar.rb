class ClaudeTouchbar < Formula
  desc "Animated pixel critter in the Touch Bar that shows what Claude Code is doing"
  homepage "https://github.com/abhisheksharm-3/claude-touchbar"
  url "https://github.com/abhisheksharm-3/claude-touchbar/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "bc52d20b1905e1038eae212cfa119efdfb6c070c2add0b93ae88ccf516bbf028"
  license "MIT"

  depends_on "jq"
  depends_on :macos

  def install
    system ENV.cc, "-fobjc-arc", "-O2", "-Wno-deprecated-declarations",
           "-framework", "AppKit", "-framework", "QuartzCore", "-o", "claude-touchbar", "src/main.m"
    bin.install "claude-touchbar"
    bin.install Dir["bin/*"]
  end

  def caveats
    <<~EOS
      Wire it into Claude Code and start it at login:
        claude-touchbar-setup

      Before uninstalling, remove the wiring:
        claude-touchbar-setup uninstall
    EOS
  end

  test do
    assert_predicate bin/"claude-touchbar", :executable?
    system "sh", "-n", bin/"claude-touchbar-setup"
    system "sh", "-n", bin/"claude-touchbar-permission"
  end
end
