# Generated from the verified upstream release assets; no product compilation.
class CareervectorCli < Formula
  desc "CareerVector command line: evidence-backed CVs, letters and applications as plain files"
  homepage "https://careervector.corbet.ch"
  version "0.2.0"
  license "FSL-1.1-ALv2"

  base = "https://forge.corbet.ch/corbet-fsl/careervector-cli/releases/download/v#{version}"

  on_macos do
    on_arm do
      url "#{base}/cv-macos-arm64"
      sha256 "6a7c36c72c9ed9c8010fb266c12db39880bed1aecbea06c769cc117485c372fe"
    end
    on_intel do
      url "#{base}/cv-macos-x86_64"
      sha256 "ebab609b7fa8a4264d5154673b48997fbcefd582dcc2eb91c97487ceb0a28a55"
    end
  end

  on_linux do
    on_arm do
      url "#{base}/cv-linux-aarch64"
      sha256 "da29ceb2c2189a6ea348b73727abee64d53eaf25ce03f5efe6e5456d06181869"
    end
    on_intel do
      url "#{base}/cv-linux-x86_64"
      sha256 "bc50b136b4b562c3ec64bb39bbf1aa3a4ca87834104e25726628d1132eba61a7"
    end
  end

  def install
    bin.install Dir["cv-*"].first => "cv"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cv --version")
  end
end
