class RustdeskCli < Formula
  desc "Headless RustDesk client CLI (no GUI, no official binary)"
  homepage "https://github.com/4nkitd/rustdesk-cli"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.5.0/rdcli-darwin-arm64"
      sha256 "077caf0b0e2c6a0c06e9fd8044e7e4bbfc719193adff85a36d81255a9015f58b"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.5.0/rdcli-darwin-amd64"
      sha256 "dacde969f42f42288b6b4818d39bae08dce543960ae63424614ff26fe2d39af2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.5.0/rdcli-linux-arm64"
      sha256 "e7573c6b12654c9f68eb14c8a8cb0c7271f5265d92b1640fc0200dca3bf10fae"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.5.0/rdcli-linux-amd64"
      sha256 "5016cd60b375bcebf5a25034149456271638aa868656d3dd02e9850b2f91bdd7"
    end
  end

  resource "licenses" do
    url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.5.0/rdcli-licenses.tar.gz"
    sha256 "7a26d462c40f86990573dade131b99411d6d50a62fc1cfc4f1b251348bb2a06f"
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
