class Devpro < Formula
  include Language::Python::Virtualenv

  # Developer Keyoxide: https://keyoxide.org/wkd/benn@bennherrera.dev
  desc "Product-grade AI-assisted development process"
  homepage "https://github.com/benn-herrera/devpro"
  url "https://github.com/benn-herrera/devpro/archive/refs/tags/v0.20.0.tar.gz"
  sha256 "21857cfe3610e00861d7452421e819dad1c5b1ba7a160c460a501f4c25966be0"
  license "MIT"
  head "https://github.com/benn-herrera/devpro.git", branch: "main"

  depends_on "python"

  # devpro has no runtime dependencies, so the venv takes no resources. Its
  # build backend, setuptools, comes from pip's isolated build environment,
  # which virtualenv_install_with_resources keeps on.
  def install
    virtualenv_install_with_resources
  end

  # `devpro --version` prints `devpro.__version__`, a bare semver. A stable
  # install was built from the tag the formula names, so the two agree; a HEAD
  # install is some other commit and may carry a version the formula does not
  # name.
  test do
    reported = shell_output("#{bin}/devpro --version").strip
    assert_match(/\A\d+\.\d+\.\d+\z/, reported)
    assert_equal version.to_s, reported if active_spec_sym == :stable
  end
end
