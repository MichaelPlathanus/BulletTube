class DownloadJob < ApplicationJob
  queue_as :default

  def perform(download_id)
    download = Download.find(download_id)
    download.update!(status: "running")
    broadcast_log(download, "Iniciando download...")
    broadcast_status(download)

    require_relative "../../lib/yt_extractor/downloader"

    downloader = YtExtractor::Downloader.new(download.url, download.browser, download.quality)
    method = download.mode == "audio" ? :fetch_audio_stream : :fetch_video_stream

    success = downloader.send(method) do |line|
      next if line.strip.empty?

      download.append_log(line)
      broadcast_log(download, line)

      if (m = line.match(/Destination: .+?([^\/]+\.(mp4|mp3|webm|mkv))$/))
        download.update_columns(title: m[1])
      end
    end

    log = download.log.to_s
    actually_done = success ||
                    log.include?("[Merger] Merging formats into") ||
                    log.match?(/\[download\] 100% of .+ in \d+:\d+:\d+/)

    if actually_done
      download.update!(status: "done")
      broadcast_log(download, "--- Download concluido com sucesso ---")
    else
      download.update!(status: "failed")
      broadcast_log(download, "--- Falha no download ---")
    end

    broadcast_status(download)
  end

  private

  def broadcast_log(download, line)
    Turbo::StreamsChannel.broadcast_append_to(
      "download_#{download.id}",
      target: "log_#{download.id}",
      partial: "downloads/log_line",
      locals: { line: line }
    )
  end

  def broadcast_status(download)
    Turbo::StreamsChannel.broadcast_replace_to(
      "download_#{download.id}",
      target: "status_#{download.id}",
      partial: "downloads/status_badge",
      locals: { download: download }
    )
  end
end
