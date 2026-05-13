module YtExtractor
  OUTPUT_DIR = File.expand_path("~/Downloads/BulletDownloader")

  VIDEO_FORMAT = {
    "best"  => "bestvideo[ext=mp4]+bestaudio[ext=m4a]/best[ext=mp4]/best",
    "1080p" => "bestvideo[height<=1080][ext=mp4]+bestaudio[ext=m4a]/best[height<=1080][ext=mp4]/best",
    "720p"  => "bestvideo[height<=720][ext=mp4]+bestaudio[ext=m4a]/best[height<=720][ext=mp4]/best",
    "480p"  => "bestvideo[height<=480][ext=mp4]+bestaudio[ext=m4a]/best[height<=480][ext=mp4]/best",
    "360p"  => "bestvideo[height<=360][ext=mp4]+bestaudio[ext=m4a]/best[height<=360][ext=mp4]/best",
  }.freeze

  AUDIO_QUALITY = {
    "best" => "0",
    "320k" => "0",
    "256k" => "2",
    "192k" => "4",
    "128k" => "6",
  }.freeze

  class Downloader
    def initialize(url, browser, quality = "best")
      @url     = url
      @browser = browser
      @quality = quality.presence || "best"
      FileUtils.mkdir_p(OUTPUT_DIR)
    end

    # CLI: prints ANSI output directly
    def fetch_video
      execute_cli(video_args)
    end

    def fetch_audio
      execute_cli(audio_args)
    end

    # Web: streams each output line to the given block
    def fetch_video_stream(&block)
      execute_stream(video_args, &block)
    end

    def fetch_audio_stream(&block)
      execute_stream(audio_args, &block)
    end

    private

    def video_args
      fmt = VIDEO_FORMAT[@quality] || VIDEO_FORMAT["best"]
      "#{js_runtime_flag} --cookies-from-browser #{@browser} -f \"#{fmt}\" -o \"#{OUTPUT_DIR}/%(title)s.%(ext)s\""
    end

    def audio_args
      q = AUDIO_QUALITY[@quality] || "0"
      "#{js_runtime_flag} --cookies-from-browser #{@browser} -x --audio-format mp3 --audio-quality #{q} -o \"#{OUTPUT_DIR}/%(title)s.%(ext)s\""
    end

    def node_binary
      nvm_node = File.expand_path("~/.nvm/versions/node")
      return nil unless Dir.exist?(nvm_node)

      Dir.glob("#{nvm_node}/*/bin/node").max_by do |p|
        p.split("/").last(3).first.delete_prefix("v").split(".").map(&:to_i)
      end
    end

    def yt_dlp_bin
      [
        File.expand_path("~/.local/bin/yt-dlp"),
        "/usr/local/bin/yt-dlp",
        "/usr/bin/yt-dlp"
      ].find { |p| File.executable?(p) } || "yt-dlp"
    end

    def js_runtime_flag
      bin = node_binary
      bin ? "--js-runtimes node:#{bin}" : ""
    end

    def execute_cli(args)
      command = "#{yt_dlp_bin} #{args} \"#{@url}\""

      UI.info("Executando yt-dlp...")
      UI.blank

      if system(command)
        UI.blank
        UI.success("Download concluido.")
        UI.label("destino", OUTPUT_DIR)
      else
        UI.blank
        UI.error("Falha no download. Verifique se o yt-dlp esta instalado, a URL esta correta e se o #{@browser} esta fechado.")
        exit 1
      end

      UI.blank
    end

    def execute_stream(args, &block)
      command = "#{yt_dlp_bin} #{args} \"#{@url}\" 2>&1"

      IO.popen(command) do |io|
        io.each_line { |line| block.call(line.chomp) }
      end

      $?.success?
    end
  end
end
