class Crossroom < Formula
  desc "Put your AI agents in one room. Crossroom keeps the recap"
  homepage "https://crossroom.dev"
  url "https://registry.npmjs.org/crossroom/-/crossroom-0.4.0.tgz"
  sha256 "15ef521df19b510f846c6725aae3d11c22041f4288b8cf815740bb62562ba92e"
  license "Apache-2.0"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crossroom --version").strip
  end
end
