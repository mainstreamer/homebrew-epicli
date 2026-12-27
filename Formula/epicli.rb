class Epicli < Formula
  desc "One-command shell setup: tools, shortcuts and prompt"
  homepage "https://github.com/mainstreamer/config"
  url "https://github.com/mainstreamer/config/releases/download/v5.0.0/epicli-5.0.0.tar.gz"
  sha256 "8c9d13ffd02a9626ed2c5840dd91df4c878f600a188ddf8a927e85d53de71f95"
  license "MIT"

  def install
    libexec.install Dir["*"]
    (bin/"epicli").write <<~EOS
      #!/usr/bin/env bash
      export EPICLI_HOMEBREW=1
      exec bash "#{libexec}/epicli" "$@"
    EOS
  end

  def caveats
    <<~EOS
      Run 'epicli' to complete setup (installs tools and shell config).
      Run 'epicli help' for available commands.
    EOS
  end
end
