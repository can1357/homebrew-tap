class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.8.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20261229-033117-83588ff/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.16/omp-darwin-arm64"
      sha256 "468934bbc7aa877ecf4b0a080782631325fd17e8eb0cf8f3080046b23f981b2d"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261229-033117-83588ff/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.16/omp-darwin-x64"
      sha256 "467322cbff0e313297235a64459429386fbcecce8c5f85afd1ffaabf2c33b31d"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20261229-033117-83588ff/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.16/omp-linux-arm64"
      sha256 "be61766ad3cb4ec9f4d231571cd60f9ff1d95e089d2992737ab8efe1177fe485"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20261229-033117-83588ff/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.8.16/omp-linux-x64"
      sha256 "98a41b919cf47957d8b69bc08b4616ba3ff1263cb2c54162da6b562f32e358f7"
    end
  end

  def install
    bin.install Dir["omp-*"].first => "omp"
    (bin/"omp").chmod 0555
    with_env(HOME: buildpath) do
      generate_completions_from_executable(bin/"omp", "completions", shells: [:bash, :zsh, :fish])
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/omp --version")
  end
end
