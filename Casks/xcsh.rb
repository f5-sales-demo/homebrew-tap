cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "26.3.1"
  sha256 arm:   "df6fce62bc86ee28c091cd029b36e76c19a1743d3ffa04077f98cb14a43baf09",
         intel: "6a39bd6272577968bfbe15ffe16cbf82c96498bd860e9713350df425195af486"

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
