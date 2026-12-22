# Odd Studios · Homebrew tap

Use [Homebrew](https://brew.sh/) on macOS or Linux to install command-line tools from [Odd Studios](https://github.com/danyblitz-bit). Each file below tells Homebrew which Python source package to download and how to verify it.

## Install with Homebrew

Add the tap and install the tool you need. For example, to try Photo MetaClean, run the following commands in your terminal.

```sh
brew tap danyblitz-bit/tap
brew install danyblitz-bit/tap/photo-metaclean
photometaclean --help
```

| Formula | Command | Purpose |
| --- | --- | --- |
| [photo-metaclean](Formula/photo-metaclean.rb) | `photometaclean` | Inspect and remove selected JPEG and PNG metadata |
| [pdf-metaclean](Formula/pdf-metaclean.rb) | `pdfmetaclean` | Inspect document metadata in PDF files |
| [issue-gate](Formula/issue-gate.rb) | `issuegate` | Generate GitHub issue forms |
| [site-auditor](Formula/site-auditor.rb) | `siteauditor` | Check a website and generate a report |

Use the formula name in place of `photo-metaclean` in the install command. Check the version and dependencies in each formula before installing. The published packages can differ from the latest source on GitHub.

For Windows installations with Scoop, see the [Odd Studios Scoop bucket](https://github.com/danyblitz-bit/scoop-bucket).
