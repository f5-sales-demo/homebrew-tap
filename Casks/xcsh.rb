cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.27.4"
  sha256 arm:   "414df6ecd793a5fb31396bdf439c83a83447d89fecc607e9666438dfb2ef70e4",
         intel: "8419b2cac5ccb7ffb16708dd450d0cbc4c6800bc00d7034cf6a35df077de24d6"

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
