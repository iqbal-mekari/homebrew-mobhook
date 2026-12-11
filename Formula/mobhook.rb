class Mobhook < Formula
  desc "Mobile-first git hooks manager"
  homepage "https://github.com/iqbal-mekari/mobhook"
  version "0.5.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/iqbal-mekari/mobhook/releases/download/v0.5.0/mobhook-aarch64-apple-darwin.tar.gz"
      sha256 "54a30f67d49e924109bb9105940ec40988c299e7ab20d1df43174ee098da0789"
    else
      url "https://github.com/iqbal-mekari/mobhook/releases/download/v0.5.0/mobhook-x86_64-apple-darwin.tar.gz"
      sha256 "38b391e4343ec5b9f90d7fa686cdc1b1b5a7b56bc1cacc4cd286fa020d97508f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/iqbal-mekari/mobhook/releases/download/v0.5.0/mobhook-aarch64-unknown-linux-musl.tar.gz"
      sha256 "76c535305de129bf6a2337b73d87b041639017afd09f7a7d00a4b7f1c2681770"
    else
      url "https://github.com/iqbal-mekari/mobhook/releases/download/v0.5.0/mobhook-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c2c7fe09843e8314974cd03faae9bd975e1a07c250a65b0cf06aa62c735c139"
    end
  end

  def install
    bin.install "mobhook"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mobhook --version")
  end
end
