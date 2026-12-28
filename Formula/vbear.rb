# typed: strict
# frozen_string_literal: true

# Installs vbear, with its editor built in.
class Vbear < Formula
  desc "Manage the rules and skills that guide your coding agents"
  homepage "https://github.com/griffinclark/vbear"
  url "https://github.com/griffinclark/vbear/releases/download/v1.3.0/vbear_1.3.0_source.tar.gz"
  sha256 "823abe8817a57b07b68d5c876dc30336031d0f854b63e9d2874295fa87b4500b"
  license "MIT"

  bottle do
    root_url "https://github.com/griffinclark/homebrew-tap/releases/download/vbear-1.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4c5b1121cada464c4ef97c2cba0292bc156e05f2922b523dfe982d821a069c3c"
    sha256 cellar: :any,                 x86_64_linux: "5e182455bc2c2e14d01774f7a8ccdc615560740fab27cac30a614a1f68400138"
  end

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-X main.version=#{version}"), "./cmd/vbear"
    prefix.install "web/dist/NOTICE.txt"
  end

  def caveats
    <<~EOS
      Run this in one of your projects to get started:
        vbear init
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vbear version")

    ENV["VBEAR_DATA_DIR"] = testpath/"data"
    system "git", "init", testpath/"project"
    cd testpath/"project" do
      assert_match "Created your harness", shell_output("#{bin}/vbear init")
      assert_match "My harness | 1.0.0", shell_output("#{bin}/vbear harness context .")
    end
  end
end
