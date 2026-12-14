class Flightzen < Formula
  desc "Spacecraft packet dictionaries as code: lint, decode, diff and explain CCSDS packets"
  homepage "https://github.com/kaalZ-aerospace/flightzen"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.3.0/flightzen-aarch64-apple-darwin.tar.gz"
      sha256 "a340f5ec3dfb7290717f3ed21d20bd4365d26ddcd93ac8a195a196d8e727e1c4"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.3.0/flightzen-x86_64-apple-darwin.tar.gz"
      sha256 "49855ee6b6fda8f62307e4f163e8e60760f9de954432c3f5edf937ae2a08a168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.3.0/flightzen-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b3f26f3e562a5ea3e7458dc2538bbfac5f5f4994d4a06abe8570d6ba1b8c735b"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.3.0/flightzen-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd9bcb5cd83c0009ca0b9f1b28dc501a9ddc01cc0388d932a95795a31069f827"
    end
  end

  def install
    bin.install "flightzen"
    bash_completion.install "flightzen.bash" => "flightzen"
    zsh_completion.install "_flightzen"
    fish_completion.install "flightzen.fish"
    pwsh_completion.install "flightzen.ps1"
    man1.install "flightzen.1" if File.exist?("flightzen.1")
    prefix.install "LICENSE", "README.md"
  end

  test do
    assert_match "flightzen", shell_output("#{bin}/flightzen --version")
    (testpath/"t.flightzen").write <<~EOS
      [mission]
      name = "T"
      version = "0.1.0"
      endianness = "big"

      [[packet]]
      name = "HK"
      apid = 0x200
      secondary_header = "none"

        [[packet.field]]
        name = "mode"
        offset_bits = 0
        type = "u8"
    EOS
    assert_match "0 error", shell_output("#{bin}/flightzen lint #{testpath}/t.flightzen")
  end
end
