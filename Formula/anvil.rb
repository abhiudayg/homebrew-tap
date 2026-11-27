class Anvil < Formula
  desc "Learn Go by building real tools and debugging them"
  homepage "https://anvil.abhiudayg.dev"
  version "0.1.0"
  license "MIT"
  head "https://github.com/abhiudayg/anvil.git", branch: "main"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/abhiudayg/anvil/releases/download/v0.1.0/anvil_darwin_arm64.tar.gz"
      sha256 "6bcef665d0c5543ffc58414f1aa44164cd0dc7d6ef020619279f0a900474643b"
    else
      url "https://github.com/abhiudayg/anvil/releases/download/v0.1.0/anvil_darwin_amd64.tar.gz"
      sha256 "1bb3a3464a35b1199b79a56595777f83a3891dc706c0335b88f1895a34085af9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/abhiudayg/anvil/releases/download/v0.1.0/anvil_linux_arm64.tar.gz"
      sha256 "b182e8e6c9c217017b413fdbf7bf00af94b990f981d80cbe2162e8f25a42ef82"
    else
      url "https://github.com/abhiudayg/anvil/releases/download/v0.1.0/anvil_linux_amd64.tar.gz"
      sha256 "f83b3b34a33afcefb581ce4f6e22552496ad245bc2956b6b9359088d7a0fba11"
    end
  end

  depends_on "go" => :build if build.head?

  def install
    if build.head?
      system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/anvil"
    else
      bin.install "anvil"
    end
  end

  test do
    output = shell_output("#{bin}/anvil help")
    assert_match "learn Go by building", output
  end
end
