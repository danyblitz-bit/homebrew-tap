# Odd Studios · Homebrew tap

Use [Homebrew](https://brew.sh/) on macOS or Linux to install command-line tools from [Odd Studios](https://github.com/danyblitz-bit). Each file below tells Homebrew which Python source package to download and how to verify it.

All four tools passed [installation and command tests](https://github.com/danyblitz-bit/homebrew-tap/actions/runs/51035418215) on macOS 26 with Apple silicon and Ubuntu 24.04 x64.

## Install with Homebrew

Add the tap and install the tool you need. For example, to try Photo MetaClean, run the following commands in your terminal.

```sh
brew tap danyblitz-bit/tap
brew install danyblitz-bit/tap/photo-metaclean
photometaclean --help
```

| Formula | Release | Command | Purpose |
| --- | --- | --- | --- |
| [photo-metaclean](Formula/photo-metaclean.rb) | [1.1.1](https://github.com/danyblitz-bit/photo-metaclean/releases/tag/v1.1.1) | `photometaclean` | Remove selected JPEG and PNG metadata without re-encoding images |
| [pdf-metaclean](Formula/pdf-metaclean.rb) | [1.0.2](https://github.com/danyblitz-bit/pdf-metaclean/releases/tag/v1.0.2) | `pdfmetaclean` | Inspect and remove PDF document information and catalog XMP |
| [issue-gate](Formula/issue-gate.rb) | [1.0.1](https://github.com/danyblitz-bit/issue-gate/releases/tag/v1.0.1) | `issuegate` | Generate GitHub issue forms with required reproduction steps |
| [site-auditor](Formula/site-auditor.rb) | [1.0.1](https://github.com/danyblitz-bit/site-auditor/releases/tag/v1.0.1) | `siteauditor` | Check web page metadata, response times and internal links |

Use the formula name in place of `photo-metaclean` in the install command. To update a previously installed tool, run `brew update` and `brew upgrade danyblitz-bit/tap/photo-metaclean`. Check the installed version with `photometaclean --version`.

For Windows installations with Scoop, see the [Odd Studios Scoop bucket](https://github.com/danyblitz-bit/scoop-bucket).

## Intel Macs

Homebrew lists [Intel Macs as Tier 3](https://docs.brew.sh/Support-Tiers). Our [Intel test](https://github.com/danyblitz-bit/homebrew-tap/actions/runs/51032106700) stopped before any of the four tools could run. The runner already had a separate Python 3.13 installation, which prevented Homebrew from linking its own Python.

If you encounter the same conflict, you can try the Python wheel from the **Release** column above in a separate virtual environment. Each release links to its installation guide. We have not verified that route on an Intel Mac.
