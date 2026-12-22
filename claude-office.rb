# typed: false
# frozen_string_literal: true

class ClaudeOffice < Formula
  desc "Local CORS proxy so the Claude for Office add-in can use a self-hosted LLM gateway"
  homepage "https://github.com/f5-sales-demo/claude-office"
  version "0.3.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.3.4/claude-office-darwin-arm64.zip"
      sha256 "532ff52320d0985f27e2c748c24692823b61fc041b69d76b4ef0dcbead13f42a"
    else
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.3.4/claude-office-darwin-x64.zip"
      sha256 "69d976e3ba91b6624adecfeda2280e3a5b654d117d6a68f320a35cbfea157873"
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
