cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.27.1"
  sha256 arm:   "68f58e4a84a5eb260e5c55efe5e74b2608e95f26ee57a523879ea88b5c1b60aa",
         intel: "f0687ecbda8440eeef640be738ead9554eade328cbd70e6e3cec7064f8d6b08f"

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
