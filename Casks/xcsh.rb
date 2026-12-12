cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.0.3"
  sha256 arm:   "466ff6cdd3a5935b47efed6d0e54ecc97ba49820205c498e5d0c1762f384bab2",
         intel: "2207d48644e3a46da5fdd8fcd3a4fec29bd112fc5cd046f7ecc3a8053fab9990"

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
