class Ethip < Formula
  desc "Find, read, write and simulate EtherNet/IP devices"
  homepage "https://github.com/monindo/ethip-cli"
  url "https://maven.monindo.com/com/monindo/protocol/ethip-cli/0.1.3/bin/ethip-cli/ethip-cli-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "4a6619ba7d2804b8eecf377c0f58a03ae32b424318fbcd476e074c09ebb2edc0"
  # ethip-cli: AGPL-3.0-only. The Java runtime in the archive (OpenJDK): GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  # Without it, Homebrew rewrites the names in the Java libraries and breaks the signature of the app.
  preserve_rpath

  def install
    libexec.install "ethip.app"
    prefix.install "licenses"
    bin.write_exec_script libexec/"ethip.app/Contents/MacOS/ethip"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/ethip version")
  end
end
