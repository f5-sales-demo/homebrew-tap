# typed: false
# frozen_string_literal: true

class ClaudeOffice < Formula
  desc "Local CORS proxy so the Claude for Office add-in can use a self-hosted LLM gateway"
  homepage "https://github.com/f5-sales-demo/claude-office"
  version "0.3.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.3.2/claude-office-darwin-arm64.zip"
      sha256 "a33139fef9a385f81466e3f77387eafaf22ade295032fd6ecd7b7371fbc594af"
    else
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.3.2/claude-office-darwin-x64.zip"
      sha256 "a68d9cc019dfaf1f7398eeb1e95c42e95a06d38690da050085f1e1f2a453196f"
    end
  end

  def install
    bin.install "claude-office"
  end

  service do
    run [opt_bin/"claude-office", "run"]
    keep_alive true
    log_path var/"log/claude-office.log"
    error_log_path var/"log/claude-office.log"
  end

  def caveats
    <<~EOS
      Quick start (macOS, while on your VPN):

      1. For LiteLLM with an OpenAI model catalog and Anthropic Messages:
           claude-office set-upstream https://your-gateway.example.com --litellm-anthropic
         For transparent forwarding, omit --litellm-anthropic.
         First setup saves a free HTTPS port for subsequent restarts.
         Plain HTTP is disabled by default.
         This starts or restarts the background service.

      2. In the Claude for Office add-in, open the Gateway tab and set:
           Gateway URL:  the URL printed by claude-office url
           Token:        your gateway API key

         In LiteLLM mode, the default URL ends in /anthropic.
         In transparent mode, replace <PATH> with your gateway's API prefix
         or remove it if the API is served at the root.

      To keep an existing Gateway URL, pin its HTTPS port (formerly 8443 by default):
        claude-office set-ports --https-port 8443
      To assign a new HTTPS port: claude-office set-ports --https-port auto
      Apply port changes with:    brew services restart claude-office
      Reprint the Gateway URL:   claude-office url
      Check ports and upstream:   claude-office doctor
    EOS
  end
end
