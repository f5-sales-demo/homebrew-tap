cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "32.0.2"
  sha256 arm:   "42c5b70dc269a2996b98bcecf923a6cb9f518ce5ea5c6747af172d93d22b54f4",
         intel: "4fe53ddead0752004759e40850e2da2be01c73469431f434a4850a1ce4e6a359"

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
