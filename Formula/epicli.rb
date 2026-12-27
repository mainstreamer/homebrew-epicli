class Epicli < Formula
  desc "One-command shell setup: tools, shortcuts and prompt"
  homepage "https://github.com/mainstreamer/config"
  url "https://github.com/mainstreamer/config/releases/download/v5.1.0/epicli-5.1.0.tar.gz"
  sha256 "d45f3193cb2a972e1d8689f1305449c08fb3505e89b8be1b62307a8a96c4d3b6"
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
