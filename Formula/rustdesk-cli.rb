class RustdeskCli < Formula
  desc "Headless RustDesk client CLI (no GUI, no official binary)"
  homepage "https://github.com/4nkitd/rustdesk-cli"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.6.0/rdcli-darwin-arm64"
      sha256 "bb74dfee50584e1c2d1cb1d654fdc19006ad8709a54ad7606a8f2506732693a0"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.6.0/rdcli-darwin-amd64"
      sha256 "92a2628305820e9bf99af86229493399b54112934e300ecf25f04c2151055c40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.6.0/rdcli-linux-arm64"
      sha256 "e26695d1e83c831404570766af7ad2d4947b1023bffabd999b69cb3f8026f145"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.6.0/rdcli-linux-amd64"
      sha256 "b7c8a13ad3ea0465ec3995c3a55c470831ec4950000e4c47b6aef1ab61bc3401"
    end
  end

  resource "licenses" do
    url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.6.0/rdcli-licenses.tar.gz"
    sha256 "e0989bb5aacf750f87855ad53d888596421736fb752dcbdcf21be026a80a3898"
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "rdcli-darwin-arm64" => "rdcli"
      else
        bin.install "rdcli-darwin-amd64" => "rdcli"
      end
    elsif Hardware::CPU.arm?
      bin.install "rdcli-linux-arm64" => "rdcli"
    else
      bin.install "rdcli-linux-amd64" => "rdcli"
    end
    resource("licenses").stage do
      (pkgshare/"licenses").install Dir["*"]
    end
  end

  test do
    assert_equal "rdcli v#{version}", shell_output("#{bin}/rdcli version").strip
    assert_equal "rdcli v#{version}", shell_output("#{bin}/rdcli --version").strip
    assert_path_exists pkgshare/"licenses/THIRD_PARTY_NOTICES.md"
    assert_match "health snapshot", shell_output("#{bin}/rdcli status --help")
    assert_match "round-trip latency", shell_output("#{bin}/rdcli bench --help")
  end
end
