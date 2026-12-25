# Homebrew formula for the personal tap (D358), the repository
# liam-selfors/homebrew-hotdocs, installed with
#
#   brew install liam-selfors/hotdocs/hotdocs
#
# Its template is packaging/homebrew/hotdocs.rb in liam-selfors/hotdocs;
# change both together. `url` and `sha256` are kept on the newest PyPI
# release by .github/workflows/follow-pypi.yml (see the README).
#
# It installs the downloaded sdist, whose checksum the formula pins, and its
# pinned dependencies from PyPI into a private virtual environment.
# Dependencies are installed from wheels, not built from source (DuckDB's
# source build is impractical), so this formula suits a personal tap, not
# homebrew-core. `url` is the sdist URL that PyPI lists for a release
# (`brew audit` rejects the short /packages/source/ form).
class Hotdocs < Formula
  desc "Spec-driven agentic development: specs in, verified code out"
  homepage "https://github.com/liam-selfors/hotdocs"
  url "https://files.pythonhosted.org/packages/1a/c7/77e3de46040cce91e1c78391d9841d328c488ba3753f353707c6b42de3ab/hotdocs-0.1.0a7.tar.gz"
  sha256 "5f357747d6b336a58ef0e1dbd97da0939180c78b4bfe109d11ff5823318b066b"
  license "Apache-2.0"

  depends_on "python@3.14"
  depends_on "node" => :recommended # only for components with javascript assets

  def install
    python = formula_opt_bin("python@3.14")/"python3.14"
    system python, "-m", "venv", libexec
    system libexec/"bin/pip", "install", "--no-cache-dir", buildpath
    bin.install_symlink libexec/"bin/hotdocs"
  end

  test do
    system "git", "init", "-q", "-b", "main"
    # --yes takes the first available provider; with none, init says so and
    # carries on, so the test needs no model provider.
    system bin/"hotdocs", "init", "--example", "--yes"
    assert_match "0 hard failure(s)", shell_output("#{bin}/hotdocs lint")
  end
end
