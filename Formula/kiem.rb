class Kiem < Formula
  desc "Local-first project memory for agents"
  homepage "https://github.com/tijs/kiem"
  version "0.5.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/tijs/kiem/releases/download/v#{version}/kiem-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "a07dfb610a87fcbfab3da334b9e834366901abee3ef176d163e4d4f9946526e6"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/tijs/kiem/releases/download/v#{version}/kiem-#{version}-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "998da1236882d6ecfabcc469a262cdeca5d645f51f96f654b94f460838f95003"
  end

  def install
    bin.install "kiem"
  end

  service do
    run [opt_bin/"kiem", "sync"]
    environment_variables PATH: std_service_path_env
    keep_alive true
    log_path var/"log/kiem.log"
    error_log_path var/"log/kiem.log"
  end

  def caveats
    <<~EOS
      Kiem stores notes locally. To replicate, configure both Tailscale hosts
      with kiem setup before starting the service. See the migration guide
      at https://github.com/tijs/kiem/tree/main/deploy
    EOS
  end

  test do
    assert_match "0.5.0", shell_output("#{bin}/kiem --version")
    system bin/"kiem", "--data-dir", testpath/"store", "note", "add", "--project", "test", "Fixture"
    assert_match "Fixture", shell_output("#{bin}/kiem --data-dir #{testpath}/store notes --project test")
  end
end
