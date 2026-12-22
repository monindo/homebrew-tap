class Modbus < Formula
  desc "Read, write, scan and simulate Modbus devices"
  homepage "https://github.com/monindo/modbus-cli"
  url "https://maven.monindo.com/com/monindo/protocol/modbus-cli/0.1.3/bin/modbus-cli/modbus-cli-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "e502626aaf772ccb84547dbadda03d01e7f7e98b230c5625d7f2f3ddf97aefb3"
  # modbus-cli: AGPL-3.0-only. The Java runtime in the archive (OpenJDK): GPL-2.0 with the Classpath Exception.
  license all_of: [
    "AGPL-3.0-only",
    { "GPL-2.0-only" => { with: "Classpath-exception-2.0" } },
  ]

  depends_on arch: :arm64
  depends_on :macos

  # Without it, Homebrew rewrites the names in the Java libraries and breaks the signature of the app.
  preserve_rpath

  def install
    libexec.install "modbus.app"
    prefix.install "licenses"
    bin.write_exec_script libexec/"modbus.app/Contents/MacOS/modbus"
  end

  test do
    assert_match "\"#{version}\"", shell_output("#{bin}/modbus version")
  end
end
