class MacosRufus < Formula
  desc "Rufus for macOS — create bootable Windows and Linux USB drives"
  homepage "https://github.com/yaviral17/macos-rufus"
  url "https://github.com/yaviral17/macos-rufus/archive/refs/tags/v1.3.1.tar.gz"
  sha256 "affd95b3b085452b482132517f894e0869e5b8e7be6eda878bf2955398d7ea88"
  license "MIT"

  depends_on "python@3.12"
  depends_on "wimlib"

  def install
    venv = libexec/"venv"
    system "python3", "-m", "venv", venv
    system "#{venv}/bin/pip", "install", "--quiet", "rich", "requests", "playwright"
    libexec.install "rufus.py"

    (bin/"macos-rufus").write <<~SH
      #!/bin/bash
      exec "#{libexec}/venv/bin/python3" "#{libexec}/rufus.py" "$@"
    SH
  end

  test do
    assert_path_exists bin/"macos-rufus"
    assert_match "1.3.1", shell_output("#{bin}/macos-rufus --version")
  end
end
