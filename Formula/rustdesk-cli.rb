class RustdeskCli < Formula
  desc "Headless RustDesk client CLI (no GUI, no official binary)"
  homepage "https://github.com/4nkitd/rustdesk-cli"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.7.0/rdcli-darwin-arm64"
      sha256 "6dd9835453e3324e1558324fc260d9a25897380d993a4331b61cf072f87d15bc"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.7.0/rdcli-darwin-amd64"
      sha256 "e7d302752921cab17c7c3f894e6a9a7a376dadf667610642a77d87932f2e9c7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.7.0/rdcli-linux-arm64"
      sha256 "4793e85a5a98376fa67e98c69d6e09f69262a25996826d53d22f621fe4aab2b9"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.7.0/rdcli-linux-amd64"
      sha256 "aff090557a1fece595d2225832dca40055a59a1dc638f30113960dcafa1803db"
    end
  end

  resource "licenses" do
    url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.7.0/rdcli-licenses.tar.gz"
    sha256 "b7dc82b7a093ea1772618d3b1ca1d7d0c3c05583a9f9a8cd436b217bb310fc7c"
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
