# typed: strict
# frozen_string_literal: true

# Installs vbear, with its editor built in.
class Vbear < Formula
  desc "Manage the rules and skills that guide your coding agents"
  homepage "https://github.com/griffinclark/vbear"
  url "https://github.com/griffinclark/vbear/releases/download/v1.2.0/vbear_1.2.0_source.tar.gz"
  sha256 "4754ae1ee96525046b1501ec3360178e4d3c96f6789d0ec8b3cbfb51daad39dd"
  license "MIT"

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
