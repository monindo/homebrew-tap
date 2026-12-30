class Modbus < Formula
  desc "Read, write, scan and simulate Modbus devices"
  homepage "https://github.com/monindo/modbus-cli"
  url "https://maven.monindo.com/com/monindo/protocol/modbus-cli/0.2.2/bin/modbus-cli/modbus-cli-0.2.2-macos-arm64-native.tar.gz"
  sha256 "e5e54e237ea66d3a7093f94f794769170aaff5dd7c838fcf5487c9b29d8d08e2"
  # modbus-cli: AGPL-3.0-only. The parts of GraalVM and OpenJDK in the program: GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "modbus"
    prefix.install "licenses"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/modbus version")
  end
end
