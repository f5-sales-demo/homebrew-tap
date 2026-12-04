cask "xcsh" do
  arch arm: "arm64", intel: "x64"

  version "25.4.0"
  sha256 arm:   "6d4c79d1baaf452c4690257b44556f66fd6aad910a104665f8139b0875630310",
         intel: "b4ed6211a4fceda7bddd19327277f01c5911828e77706c6476762c6c9b8f241f"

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
