class Mei < Formula
  desc "Native Apple-Silicon Swift/MLX OpenAI-compatible local inference server"
  homepage "https://github.com/tijs/mei"
  url "https://github.com/tijs/mei/releases/download/v0.31.0/mei-0.31.0-macos-arm64.tar.gz"
  sha256 "bc32e1f81e1b22292ecb04f88848d3e855fa4472708647d333fdbdf4c11af259"
  license "MIT"

  depends_on arch: :arm64

  # The tarball is a prebuilt CLI/runtime bundle: the `mei` executable plus the
  # Metal kernel library (mlx.metallib) that vmlx loads from the executable's
  # directory at runtime, plus reader-facing docs. Model weights are NEVER
  # bundled — they are staged/downloaded separately (the server is pointed at
  # locally staged MLX checkpoints via --model-dir).
  def install
    libexec.install "bin/mei", "bin/mlx.metallib"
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
    assert_path_exists libexec/"mlx.metallib"
    assert_path_exists libexec/"mlx.metallib.provenance"
  end
end
