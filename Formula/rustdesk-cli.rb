class RustdeskCli < Formula
  desc "Headless RustDesk client CLI (no GUI, no official binary)"
  homepage "https://github.com/4nkitd/rustdesk-cli"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.3.0/rdcli-darwin-arm64"
      sha256 "5eaa4b73b3aef895a8dc32442b60d0713aab84641394da670da3afa837e02aaa"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.3.0/rdcli-darwin-amd64"
      sha256 "07ac8906033439ebe1aea793a0293ed6fa5907e4f034e49af7c4a98d9e408cb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.3.0/rdcli-linux-arm64"
      sha256 "356be607f4ca9c627f8563f5b0f5795c848920174156fe72a7cc4d091f97e43f"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.3.0/rdcli-linux-amd64"
      sha256 "4094c42108bd6caf50a5201a7d822392875ce1d80efcba05b6c778c0dcacf19f"
    end
  end

  resource "licenses" do
    url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.3.0/rdcli-licenses.tar.gz"
    sha256 "f63665b0f1d7fbb03e8759aabbfd550d12d8af597138a132ad68941e65e12074"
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
  end
end
