class PdfMetaclean < Formula
  include Language::Python::Virtualenv

  desc "Inspect and remove PDF document information and catalog XMP"
  homepage "https://github.com/danyblitz-bit/pdf-metaclean"
  url "https://github.com/danyblitz-bit/pdf-metaclean/releases/download/v1.0.2/pdf_metaclean-1.0.2.tar.gz"
  sha256 "1ccbc925f91fe44bc37e975aeb1af043c8bd23e01a9a1eb862f6f84606b59a70"
  license "MIT"

  depends_on "python@3.13"

  resource "pypdf" do
    url "https://files.pythonhosted.org/packages/17/17/ee75a92718ec7212de831e71454d702225aa5e474a805cce169806044453/pypdf-6.15.0.tar.gz"
    sha256 "d39c4d955a76409284a905e2d65b40076d77ab76129e0faaeeb6612403ecfc79"
  end

  def install
    virtualenv_install_with_resources
  end

  test do
    assert_equal "PDF MetaClean #{version}", shell_output("#{bin}/pdfmetaclean --version").strip
    assert_match "self-check OK", shell_output("#{bin}/pdfmetaclean --self-check")
  end
end
