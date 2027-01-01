class Omp < Formula
  desc "Coding agent with the IDE wired in"
  homepage "https://omp.sh"
  version "19.9.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://build.stencil.so/d/omp/20270101-185217-7b1cdd4/omp-darwin-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.2/omp-darwin-arm64"
      sha256 "59b9fa34f8226dadb83f6989748abc6f0e63dd96e2fced63c958f6a0270ccc65"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20270101-185217-7b1cdd4/omp-darwin-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.2/omp-darwin-x64"
      sha256 "35f19c470cbba7cab735f53fd94574562abf5e68f8a47d27daaff2748689941f"
    end
  end

  on_linux do
    on_arm do
      url "https://build.stencil.so/d/omp/20270101-185217-7b1cdd4/omp-linux-arm64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.2/omp-linux-arm64"
      sha256 "c1b18d0796227ab69604b309fdb71d92c90fcafb634215636ea34057e82b5996"
    end
    on_intel do
      url "https://build.stencil.so/d/omp/20270101-185217-7b1cdd4/omp-linux-x64",
          using: :nounzip
      mirror "https://github.com/can1357/oh-my-pi/releases/download/v19.9.2/omp-linux-x64"
      sha256 "736190070275a4980d27e595ff63cb6a395e4ee938f8d2ab64dff0950708801f"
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
