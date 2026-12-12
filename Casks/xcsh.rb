cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.0.0"
  sha256 arm:   "f94ffa2b1ea800581555d19f4a6f9ac5520386c6c58dd671a0587e5ad6538659",
         intel: "f720e14212b24af472e10ff71f10973a1e0ca1eac2072a2a52679aac6c935e65"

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
