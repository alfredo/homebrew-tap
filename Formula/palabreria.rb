class Palabreria < Formula
  desc "Strong passwords made of words in more than English"
  homepage "https://palabreria.madewithbytes.com"
  license all_of: ["MIT", "CC-BY-SA-4.0", "CC-BY-4.0"]

  on_macos do
    on_arm do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.1.0/palabreria-mac-apple.tar.gz"
      sha256 "29046b049120834598ccfd72cd92533cfc3cfd9bf921289e1d3249378dbe8a91"
    end
    on_intel do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.1.0/palabreria-mac-intel.tar.gz"
      sha256 "9fcb8ddb4b551418bc2539bc6a3ae5cf37512adbecbfc19de5bf409e17a8a828"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.1.0/palabreria-linux-arm.tar.gz"
      sha256 "b47f0f8be697a99203a2f913c285e6e1add5cb2c56e1d44a6fa2a17856e6641a"
    end
    on_intel do
      url "https://github.com/alfredo/palabreria-cli/releases/download/v1.1.0/palabreria-linux.tar.gz"
      sha256 "3e1197f3ec75f26320abb62d699e5dc7ccf0922e666a62a1c62e46902e8211b0"
    end
  end

  def install
    bin.install "palabreria"
  end

  test do
    assert_match(/\A[a-z]{3,8}(-[a-z]{3,8}){5}\n\z/, shell_output(bin/"palabreria"))
  end
end
