module YtExtractor
  module UI
    RESET  = "\e[0m"
    BOLD   = "\e[1m"
    DIM    = "\e[2m"

    RED    = "\e[31m"
    GREEN  = "\e[32m"
    YELLOW = "\e[33m"
    CYAN   = "\e[36m"
    WHITE  = "\e[37m"
    GRAY   = "\e[90m"

    def self.header
      puts ""
      puts "#{BOLD}#{CYAN}  YT Extractor#{RESET}"
      puts "#{GRAY}  yt-dlp wrapper com suporte a videos privados#{RESET}"
      puts "#{GRAY}  #{"─" * 44}#{RESET}"
      puts ""
    end

    def self.info(msg)
      puts "  #{CYAN}>>#{RESET} #{msg}"
    end

    def self.success(msg)
      puts "  #{GREEN}ok#{RESET}  #{msg}"
    end

    def self.error(msg)
      puts "  #{RED}erro#{RESET} #{msg}"
    end

    def self.label(key, value)
      puts "  #{GRAY}#{key.ljust(10)}#{RESET} #{WHITE}#{value}#{RESET}"
    end

    def self.separator
      puts "  #{GRAY}#{"─" * 44}#{RESET}"
    end

    def self.blank
      puts ""
    end
  end
end
