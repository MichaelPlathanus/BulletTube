require "thor"
require "fileutils"
require_relative "yt_extractor/ui"
require_relative "yt_extractor/cli"
require_relative "yt_extractor/downloader"

module YtExtractor
  class Error < StandardError; end
end
