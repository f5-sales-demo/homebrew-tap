# typed: false
# frozen_string_literal: true

class ClaudeOffice < Formula
  desc "Local CORS proxy so the Claude for Office add-in can use a self-hosted LLM gateway"
  homepage "https://github.com/f5-sales-demo/claude-office"
  version "0.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.2.1/claude-office-darwin-arm64.zip"
      sha256 "904ec9a36b9fe8e97e800268d65c66f38d740643d401fd8e960a0afd4ddb4c0e"
    else
      url "https://github.com/f5-sales-demo/claude-office/releases/download/v0.2.1/claude-office-darwin-x64.zip"
      sha256 "b1b4ab8e7e419d5d0d94a00e5d99f741204be7aa271d2fa550b323d023b905ba"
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
         This starts or restarts the background service.

      2. In the Claude for Office add-in, open the Gateway tab and set:
           Gateway URL:  the URL printed by claude-office url
           Token:        your gateway API key

         In LiteLLM mode, the default URL ends in /anthropic.
         In transparent mode, replace <PATH> with your gateway's API prefix
         or remove it if the API is served at the root.

      Reprint the base URL anytime with:  claude-office url
      Check gateway reachability with:    claude-office doctor
    EOS
  end
end
