class Critter < Formula
  desc "Local AI coding agent that runs entirely on your own Mac"
  homepage "https://github.com/BananaStems/critter"
  url "https://raw.githubusercontent.com/BananaStems/critter/v1.3/scripts/critter"
  sha256 "eeb5a59c35989f90ec2febf9d254f209f7a38a9799d07b8000b52ea7935616d9"

  depends_on arch: :arm64
  depends_on "hf"
  depends_on "llama.cpp"
  depends_on macos: :ventura
  depends_on "nmap"
  depends_on "node"
  depends_on "opencode"
  depends_on "tor"

  def install
    # Homebrew saves the download under the name of the tag, such as v1.0
    bin.install Dir["*"].first => "critter"
  end

  def caveats
    <<~EOS
      To set critter up, and to open it from then on, type:
        critter
      The first time, it downloads the AI model that fits your Mac (6 to 31 GB) into ~/critter
      and puts an icon on your Desktop. Later versions arrive inside critter.
    EOS
  end

  test do
    (testpath/"critter/scripts/launch").write <<~SH
      #!/bin/bash
      echo "opened $1"
    SH
    (testpath/"critter/scripts/serve.sh").write "#!/bin/bash\n[ \"$1\" = --check ]\n"
    chmod 0755, [testpath/"critter/scripts/launch", testpath/"critter/scripts/serve.sh"]
    assert_equal "opened projects/demo\n", shell_output("#{bin}/critter projects/demo")
  end
end
