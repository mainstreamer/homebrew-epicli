class Epicli < Formula
  desc "One-command shell setup: tools, shortcuts and prompt"
  homepage "https://github.com/mainstreamer/config"
  url "https://github.com/mainstreamer/config/releases/download/v5.2.0/epicli-5.2.0.tar.gz"
  sha256 "1fa79d926bb53df3f098c69a99d71465a7c9f8ecf4862dd9c649fd59647b7ba1"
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
