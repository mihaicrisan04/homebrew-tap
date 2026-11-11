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
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.0/plugbay-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "7591782ff2b8cfd73105f8af78626f531402fdb5720f01af0f3b2491989c1883"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.0/plugbay-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "11e31965a13c9d89343e98f8c44cd5d5c9062112d13984764ef26f699421638b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.0/plugbay-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8216d4c6b9260450fc2f40b17761a53c606799ea37df19e16602b7a1ad26efee"
    end
    on_intel do
      url "https://github.com/mihaicrisan04/plugbay/releases/download/v0.3.0/plugbay-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "92b4b8e2006c246aaae381f4f47f34f7e03992cd12e9b8696725a143ebb6a6fb"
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
