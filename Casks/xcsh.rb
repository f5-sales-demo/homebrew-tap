cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.6.0"
  sha256 arm:   "0636691ead2477dc7ec65be938a9c16cbf2436a061534819456c5e62044b5d6d",
         intel: "f913fb8476d40eac5173d68d00d6a7edde4c34857cc70b9a78ca37b91c59ce71"

  url "https://github.com/f5-sales-demo/xcsh/releases/download/v#{version}/xcsh-darwin-#{arch}.dmg"
  name "xcsh"
  desc "AI coding agent for the terminal"
  homepage "https://github.com/f5-sales-demo/xcsh"

  executable_path = "xcsh.app/Contents/MacOS/xcsh-darwin-#{arch}"

  binary executable_path, target: "xcsh"

  postflight_steps do
    run executable_path, args: ["chrome", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
    run executable_path, args: ["office", "recycle"], base: :staged_path,
                    sudo: false, must_succeed: false
  end
end
