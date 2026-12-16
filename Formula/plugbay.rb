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
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.2/plugbay-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "22c52c3d7c5a6d607e40f66ce6bef53af5db991964bd4a829cb99b7228ee0202"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.2/plugbay-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "d85e9520c4d1b62fd50a07507b8f0f027736b0f8c6fc22cce20ca3f328742371"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.2/plugbay-v0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c46617652ef97c630b8669a84cfd5d4d43859b6186a1162a165bffd19956bd00"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.2/plugbay-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d143e48687ef4f10d5c561a0c0c9443a8dd1722aafae33ebef837df41b56d38c"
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
