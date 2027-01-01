class OpenconnectCli < Formula
  desc "Agent and command-line tools for OpenConnect device tunnels"
  homepage "https://openconnect.live"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://openconnect.live/dl/releases/v0.3.0/openconnect-darwin-arm64"
      sha256 "5ceab614400d876890dc989efeb82dbd7411839fe1505595a5b3f60757b8e666"
    end
    on_intel do
      url "https://openconnect.live/dl/releases/v0.3.0/openconnect-darwin-amd64"
      sha256 "c80d61eaba2eee5810dd1a16ba423b80655a0d422408f9cc18e9f8509f94b57f"
    end
  end

  on_linux do
    on_arm do
      url "https://openconnect.live/dl/releases/v0.3.0/openconnect-linux-arm64"
      sha256 "65af2c59049902ca607979e747128b89f96ba2e150acba366fc72af55dab626e"
    end
    on_intel do
      url "https://openconnect.live/dl/releases/v0.3.0/openconnect-linux-amd64"
      sha256 "2959c4e9f48f7a19e0f0e6596af4bf39db49b872fe0edbd77eaea489f0d849fc"
    end
  end

  resource "notices" do
    url "https://openconnect.live/dl/releases/v0.3.0/THIRD_PARTY_NOTICES.txt"
    sha256 "139a294fb3bebd101d078702b6777d57180c9a8aa7482ddab9eec2341af8a960"
  end

  def install
    platform = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "openconnect-#{platform}-#{arch}" => "openconnect-cli"
    resource("notices").stage { pkgshare.install "THIRD_PARTY_NOTICES.txt" }
  end

  test do
    assert_equal "openconnect #{version}", shell_output("#{bin}/openconnect-cli version").strip
    assert_match "usb doctor", shell_output("#{bin}/openconnect-cli usb --help")
    assert_match "brew upgrade", shell_output("#{bin}/openconnect-cli update")
    assert_path_exists pkgshare/"THIRD_PARTY_NOTICES.txt"
  end
end
