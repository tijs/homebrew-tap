class Mei < Formula
  desc "Native Apple-Silicon Swift/MLX OpenAI-compatible local inference server"
  homepage "https://github.com/tijs/mei"
  url "https://github.com/tijs/mei/releases/download/v1.1.15/mei-1.1.15-macos-arm64.tar.gz"
  sha256 "3625cd47aa5ec1c7ad1e5971941e09b327d6ad9bbbeeb4065f0d62785482dadb"
  license "MIT"

  depends_on arch: :arm64

  # The tarball is a prebuilt CLI/runtime bundle: the `mei` and Majorana executables plus the
  # Metal kernel library (mlx.metallib) that vmlx loads from the executable's
  # directory at runtime, plus reader-facing docs. Model weights are NEVER
  # bundled — they are staged/downloaded separately (the server is pointed at
  # locally staged MLX checkpoints via --model-dir).
  def install
    libexec.install "bin/mei", "bin/mei-majorana", "bin/mlx.metallib", "bin/libswiftCompatibilitySpan.dylib"
    libexec.install "bin/mlx.metallib.provenance" if File.exist?("bin/mlx.metallib.provenance")
    doc.install "NOTICE.md", "THIRD-PARTY-NOTICES.md", "Package.resolved"
    (bin/"mei").write_env_script libexec/"mei",
      MLXPRESS_MLX_METALLIB: libexec/"mlx.metallib"
  end

  def caveats
    <<~EOS
      Mei is a local inference server. Run setup to choose a model and see
      its download command. After saving your selection, start Mei:

        mei setup
        mei

      See https://mei.computer/ for models and setup help.
    EOS
  end

  test do
    assert_match "mei #{version}", shell_output("#{bin}/mei --version")
    assert_path_exists libexec/"libswiftCompatibilitySpan.dylib"
    assert_path_exists libexec/"mei-majorana"
    assert_path_exists libexec/"mlx.metallib"
    assert_path_exists libexec/"mlx.metallib.provenance"
  end
end
