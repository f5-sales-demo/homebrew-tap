cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.0.2"
  sha256 arm:   "dcd9a2ada30f3fcd0db604d8abd6407854754c87a433555d2b4503f027f93508",
         intel: "cec9816d698be6bb139b0dea8fd4ef6b4221fe19795295411e9225d92a7f0991"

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
