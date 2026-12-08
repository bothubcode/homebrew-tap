# typed: false
# frozen_string_literal: true

class BothubCode < Formula
  desc "BotHub Code - the AI coding agent on BotHub models"
  homepage "https://bothub.chat"
  version "1.0.4"
  license "MIT"

  depends_on "ripgrep"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/bothubcode/Code/releases/download/v1.0.4/bothub-code-darwin-arm64.tar.gz"
      sha256 "150ebac8cf953b0f2e396aaba5a960453b3237dd4f1be33bcb3209822edfe8d0"
    else
      url "https://github.com/bothubcode/Code/releases/download/v1.0.4/bothub-code-darwin-x64-baseline.tar.gz"
      sha256 "e131a916c5671b76d039267be6374b13c22397c56c2efca7dea404d36b12f1f9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/bothubcode/Code/releases/download/v1.0.4/bothub-code-linux-arm64.tar.gz"
      sha256 "19b3f927cdc094af1a6cfdb9c2430a35db8b5ef3b79650ca2e84249e4c358742"
    else
      url "https://github.com/bothubcode/Code/releases/download/v1.0.4/bothub-code-linux-x64-baseline.tar.gz"
      sha256 "15b5cca325f1a41e82b4eb601bd3bf739b41239cecb2993367f7b44fc781b4a0"
    end
  end

  def install
    bin.install "bothub-code"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bothub-code --version")
  end
end
