class Palabreria < Formula
  desc "Strong passwords made of words in more than English"
  homepage "https://palabreria.madewithbytes.com"
  license all_of: ["MIT", "CC-BY-SA-4.0", "CC-BY-4.0"]

  on_macos do
    on_arm do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.0.1/palabreria-mac-apple.tar.gz"
      sha256 "a04f8591c9c90e0cc0d2fdffa14b9170db0490cc1d2d36d7a9e13382d08d4576"
    end
    on_intel do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.0.1/palabreria-mac-intel.tar.gz"
      sha256 "6bb5455cd3ca93a43bd43c825625a3c88c89a5e7c268d8ded16ccfb6df4fa0af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.0.1/palabreria-linux-arm.tar.gz"
      sha256 "58fdda945bad597276d72ac351708e8f15d183fbd9562705919717ebce6d5f1e"
    end
    on_intel do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.0.1/palabreria-linux.tar.gz"
      sha256 "ef1d2e7f9d1b2df65a6f4ffe685903227c40b76def99bcad05f4c3b0992b3df5"
    end
  end

  def install
    bin.install "palabreria"
  end

  test do
    assert_match(/\A[a-z]{3,8}(-[a-z]{3,8}){5}\n\z/, shell_output(bin/"palabreria"))
  end
end
