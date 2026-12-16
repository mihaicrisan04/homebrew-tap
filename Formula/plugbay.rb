class Plugbay < Formula
  desc "Per-directory MCP servers and accounts for every AI agent"
  homepage "https://github.com/mihaicrisan04/plugbay"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.1/plugbay-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "261317e1bcada096e3eba152d692fee6d719027e8207e7a3b9797a1869382148"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.1/plugbay-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "43fe3a8abe9092759ad11415b7c6d47d39083104a863830f19ef2e7820acc237"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.1/plugbay-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee91ff6cd17d62763779d8b5ab4fdd4fb83e1081559b155ba1ae5a6f9a190ab1"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.1/plugbay-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "568aa668ca60dd3d19e52483c1ff15088845ac391b5e55a750194cd503cc5b56"
    end
  end

  def install
    bin.install "plugbay"
    bin.install_symlink "plugbay" => "plug"
    bin.install_symlink "plugbay" => "pb"
    %w[plugbay plug pb].each do |name|
      generate_completions_from_executable(bin/name, "completion", base_name: name)
    end
    doc.install "README.md", "LICENSE"
  end

  def caveats
    s = <<~EOS
      Move the MCP servers you already have in Claude Code and Codex into plugbay:
        plugbay migrate            # shows the plan; add --apply to do it, --undo to roll back

      Starting fresh instead? Register plugbay once, then pin servers per directory:
        plugbay setup
        plugbay use linear:work    # writes ./plugbay.toml
      The daemon starts on demand when an agent connects and exits when idle,
      so there is no service to manage. Check the installation with:
        plugbay doctor
    EOS
    on_linux do
      s += <<~EOS

        Logins and tokens are stored through the Secret Service API, so a keyring
        daemon (GNOME Keyring or KWallet) must be running in your session.
      EOS
    end
    s
  end

  test do
    assert_match(/^plugbay \d+\.\d+\.\d+/, shell_output("#{bin}/plugbay --version"))
  end
end
