# typed: strict
# frozen_string_literal: true

# Installs the vbear coding-agent configuration CLI.
class Vbear < Formula
  desc "Build and manage versioned agent environments across repositories"
  homepage "https://github.com/griffinclark/homebrew-tap"
  url "https://github.com/griffinclark/homebrew-tap/releases/download/vbear-source-0.2.0/vbear_0.2.0_source.tar.gz"
  sha256 "d4bbbb2b677a07a57b95d6099dd1af2cc01256d1e5dee700711542b75a36af9d"
  license "MIT"

  bottle do
    root_url "https://github.com/griffinclark/homebrew-tap/releases/download/vbear-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1f9e83584e3a876bbd7cc5a1427fdb6bba7977cbaeb000ce63928feda519eac3"
    sha256 cellar: :any,                 x86_64_linux: "899388c086ee89a099cc2c581d3255ccf5332d335f741136a4c5965d54ecd294"
  end

  depends_on "go" => :build

  on_linux do
    depends_on "libsecret"
  end

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags), "./cmd/vbear"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vbear version")

    (testpath/"AGENTS.md").write "# Homebrew package test\n"
    output = shell_output("#{bin}/vbear --json scan")
    assert_match '"mutated":false', output
    assert_match '"source_uri":"source://workspace/AGENTS.md"', output
  end
end
