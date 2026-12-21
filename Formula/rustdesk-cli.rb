class RustdeskCli < Formula
  desc "Headless RustDesk client CLI (no GUI, no official binary)"
  homepage "https://github.com/4nkitd/rustdesk-cli"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.4.0/rdcli-darwin-arm64"
      sha256 "9e1a471729e979d23d7cf89b22dbdaa7295986192a23fc8ffb3304b79def7383"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.4.0/rdcli-darwin-amd64"
      sha256 "913022c0b7a757f0835bf8d910c631086920d2d60504d0ab7b91ab59e115ccf7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.4.0/rdcli-linux-arm64"
      sha256 "d61a18345a0a3c06c55b4dbdd02ba5b9983353c9a33b47cd38976121ee040fa0"
    end
    on_intel do
      url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.4.0/rdcli-linux-amd64"
      sha256 "f593346590eb472abbce8493772e3afb30bfdca483105197f705ac5cbfc1524f"
    end
  end

  resource "licenses" do
    url "https://github.com/4nkitd/rustdesk-cli/releases/download/v0.4.0/rdcli-licenses.tar.gz"
    sha256 "8580d53a4c552b463ad3111ea24819cd9d3a0ca1534a7b2be6dacd0cb96de3db"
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
