cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "35.3.0"
  sha256 arm:   "dcb82d14eb30a6cb167b221912ae345282b3dbde3484b2896de3a6d476573b5d",
         intel: "cca4f2f55ecdc7054c9c154dd24bfb0279e66033f0e0c1bc056ba2af4972e08e"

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
