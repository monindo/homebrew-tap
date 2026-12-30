class Ethip < Formula
  desc "Find, read, write and simulate EtherNet/IP devices"
  homepage "https://github.com/monindo/ethip-cli"
  url "https://maven.monindo.com/com/monindo/protocol/ethip-cli/0.2.2/bin/ethip-cli/ethip-cli-0.2.2-macos-arm64-native.tar.gz"
  sha256 "3b8d10cffc62ed0cdc7875e979c5533409937e258ac49c0a531f0d5d0cdbb81b"
  # ethip-cli: AGPL-3.0-only. The parts of GraalVM and OpenJDK in the program: GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ethip"
    prefix.install "licenses"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/ethip version")
  end
end
