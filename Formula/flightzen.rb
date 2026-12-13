class Flightzen < Formula
  desc "Spacecraft packet dictionaries as code: lint, decode, diff and explain CCSDS packets"
  homepage "https://github.com/kaalZ-aerospace/flightzen"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.0/flightzen-aarch64-apple-darwin.tar.gz"
      sha256 "aa58b5968f4e1b60222d427ff9ba50e8259d4d14b16c3b85f1af42cb236ff82e"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.0/flightzen-x86_64-apple-darwin.tar.gz"
      sha256 "c3e210116a92201f088a131f37c0fa348e53ddd1f713ec2d94249041e6b19e39"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.0/flightzen-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3144f55934ef26675211456963d7d0b437c0066216fd9d74d15bc3363099bb0e"
    end
    on_intel do
      url "https://github.com/kaalZ-aerospace/flightzen/releases/download/v0.2.0/flightzen-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65f0e9198e90756096583dc9728444c3ae01ce3719b68fff25aa83d5c4b89ad3"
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
