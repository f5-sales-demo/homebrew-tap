cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.6.2"
  sha256 arm:   "058d07d8103552c7d7375db960efe39434216708ec7e4806231b10337b90a67b",
         intel: "f1eb80120100774f64400614d00de34dfc57ad4a676e038f6c967c241caf27d4"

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
