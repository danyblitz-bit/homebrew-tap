class IssueGate < Formula
  include Language::Python::Virtualenv

  desc "Generate GitHub issue forms with required reproduction steps"
  homepage "https://github.com/danyblitz-bit/issue-gate"
  url "https://github.com/danyblitz-bit/issue-gate/releases/download/v1.0.1/issue_gate-1.0.1.tar.gz"
  sha256 "dc3fd7d015f2b63f474ed444075c9a30b16d43b270518dc1813271fe98b13467"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "Issue Gate #{version}", shell_output("#{bin}/issuegate --version").strip
    assert_match "self-check OK", shell_output("#{bin}/issuegate --self-check")
  end
end
