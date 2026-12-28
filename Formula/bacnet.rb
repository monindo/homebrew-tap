class Bacnet < Formula
  desc "Discover, read, write and simulate BACnet devices"
  homepage "https://github.com/monindo/bacnet-cli"
  url "https://maven.monindo.com/com/monindo/protocol/bacnet-cli/0.2.1/bin/bacnet-cli/bacnet-cli-0.2.1-macos-arm64-native.tar.gz"
  sha256 "8d717ed585083d8909e8d9aeaa2f78cee38d3fa909232f9240d36e1c55506fca"
  # bacnet-cli: AGPL-3.0-only. The parts of GraalVM and OpenJDK in the program: GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]
  revision 1

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bacnet"
    prefix.install "licenses"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/bacnet version")
  end
end
