# typed: strict
# frozen_string_literal: true

# Installs vbear, with its editor built in.
class Vbear < Formula
  desc "Manage the rules and skills that guide your coding agents"
  homepage "https://github.com/griffinclark/vbear"
  url "https://github.com/griffinclark/vbear/releases/download/v1.3.1/vbear_1.3.1_source.tar.gz"
  sha256 "b77f4028478421191e768f9e5627a3c9b625b2181329805e82cfc18a72d80857"
  license "MIT"

  bottle do
    root_url "https://github.com/griffinclark/homebrew-tap/releases/download/vbear-1.3.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "6345ffcf9768ab001a0d3e29da6c334ac60c79981363c78841829aa2ed819e4f"
    sha256 cellar: :any,                 x86_64_linux: "12b2dbb06eb1949318b443e7898dcf5d3cd9fb3ae4fef41b34a71cc72c00c926"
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
