require "thor"
require_relative "ui"
require_relative "downloader"

module YtExtractor
  class CLI < Thor
    def self.exit_on_failure?
      true
    end

    desc "video URL", "Baixa o video na melhor qualidade usando cookies do navegador"
    method_option :browser, type: :string, default: "firefox", aliases: "-b",
                            desc: "Navegador para extrair os cookies (ex: chrome, firefox, edge)"
    def video(url)
      UI.header
      UI.label("url", url)
      UI.label("modo", "video (mp4)")
      UI.label("browser", options[:browser])
      UI.separator
      UI.blank
      Downloader.new(url, options[:browser]).fetch_video
    end

    desc "audio URL", "Baixa apenas o audio e converte para MP3"
    method_option :browser, type: :string, default: "firefox", aliases: "-b",
                            desc: "Navegador para extrair os cookies (ex: chrome, firefox, edge)"
    def audio(url)
      UI.header
      UI.label("url", url)
      UI.label("modo", "audio (mp3)")
      UI.label("browser", options[:browser])
      UI.separator
      UI.blank
      Downloader.new(url, options[:browser]).fetch_audio
    end
  end
end
