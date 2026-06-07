# SPDX-License-Identifier: Apache-2.0
class Opiestash < Formula
  desc "Local-first encrypted manager for development environments"
  homepage "https://github.com/opieeipo/stash"
  url "https://github.com/opieeipo/stash/releases/download/v0.3.0/stash-0.3.0-all.jar"
  sha256 "b82c00e083cff45761f5b700b4682afa1eb90ec7a8a590292fee44245672ad84"
  license "Apache-2.0"

  depends_on "openjdk"

  def install
    libexec.install "stash-#{version}-all.jar"
    bin.write_jar_script libexec/"stash-#{version}-all.jar", "stash"
  end

  test do
    assert_match "stash #{version}", shell_output("#{bin}/stash --version")
  end
end
