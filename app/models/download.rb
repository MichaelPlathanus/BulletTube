class Download < ApplicationRecord
  STATUSES       = %w[pending running done failed].freeze
  BROWSERS       = %w[firefox chrome brave edge].freeze
  MODES          = %w[video audio].freeze
  VIDEO_QUALITIES = %w[best 1080p 720p 480p 360p].freeze
  AUDIO_BITRATES  = %w[best 320k 256k 192k 128k].freeze

  validates :url,     presence: true
  validates :browser, inclusion: { in: BROWSERS }
  validates :mode,    inclusion: { in: MODES }
  validates :status,  inclusion: { in: STATUSES }

  def pending? = status == "pending"
  def running? = status == "running"
  def done?    = status == "done"
  def failed?  = status == "failed"

  def quality_label
    return quality if quality.blank?
    mode == "audio" ? quality : quality
  end

  def append_log(line)
    update_columns(log: "#{log.to_s}#{line}\n")
  end
end
