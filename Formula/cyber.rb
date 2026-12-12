# The Homebrew formula for cyber. scripts/release.sh fills the version,
# URLs and checksums and writes cyber.rb into the dist folder, for a tap.
class Cyber < Formula
  desc "One brain, many agents"
  homepage "https://github.com/VanitasCaesar1/cyber"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/VanitasCaesar1/cyber/releases/download/v1.0.0/cyber-1.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3a6f009058582ccbe18e74408a36534c0137d852a2362fb082f82f75ff11ec5"
    end
    on_intel do
      url "https://github.com/VanitasCaesar1/cyber/releases/download/v1.0.0/cyber-1.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "a0e23f847c6522bda224ef899b7b87a4c9049dd99b25a8c5c91fdad1c77f8695"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/VanitasCaesar1/cyber/releases/download/v1.0.0/cyber-1.0.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9f2281b9c20f0ee572a9d86faac02972559de810f0ea7ff3984bf31f26c1097"
    end
    on_intel do
      url "https://github.com/VanitasCaesar1/cyber/releases/download/v1.0.0/cyber-1.0.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d12e660dd4e0a01aace667ee1cf9914d99d2840dedef51dcd3c21b70c9600852"
    end
  end

  def install
    bin.install "cyber"
  end

  def caveats
    <<~EOS
      `cyber setup` and `cyber hooks install` add cyber's hooks to every
      Claude Code profile and agent (~/.claude*/settings.json,
      ~/.codex/hooks.json, ~/.gemini/settings.json, ~/.cursor/hooks.json),
      naming #{HOMEBREW_PREFIX}/bin/cyber. Before `brew uninstall cyber`, run

        cyber hooks uninstall --all

      or every agent session shows a hook error until those entries are
      removed.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cyber --version")
  end
end
