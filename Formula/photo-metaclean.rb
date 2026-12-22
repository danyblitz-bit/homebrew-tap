class PhotoMetaclean < Formula
  include Language::Python::Virtualenv

  desc "Remove selected JPEG and PNG metadata without re-encoding images"
  homepage "https://github.com/danyblitz-bit/photo-metaclean"
  url "https://github.com/danyblitz-bit/photo-metaclean/releases/download/v1.1.1/photo_metaclean-1.1.1.tar.gz"
  sha256 "86a8e81483f24de522a3b7760686aca2bc6b3e2997c4972425f655db1469a8f1"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "Photo MetaClean #{version}", shell_output("#{bin}/photometaclean --version").strip
    assert_match "self-check OK", shell_output("#{bin}/photometaclean --self-check")
  end
end
