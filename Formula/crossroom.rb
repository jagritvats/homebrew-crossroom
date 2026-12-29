class Crossroom < Formula
  desc "Put your AI agents in one room. Crossroom keeps the recap"
  homepage "https://crossroom.dev"
  url "https://registry.npmjs.org/crossroom/-/crossroom-0.5.0.tgz"
  sha256 "8703a89fb4f216103d0a622f0d4694acb770fa9081f30c62ecc9526b2b63aa76"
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
