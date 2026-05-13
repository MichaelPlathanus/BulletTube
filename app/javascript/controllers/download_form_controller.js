import { Controller } from "@hotwired/stimulus"

const VIDEO_OPTIONS = [
  ["Melhor disponivel", "best"],
  ["1080p (Full HD)", "1080p"],
  ["720p (HD)", "720p"],
  ["480p (SD)", "480p"],
  ["360p", "360p"]
]

const AUDIO_OPTIONS = [
  ["Melhor disponivel", "best"],
  ["320 kbps", "320k"],
  ["256 kbps", "256k"],
  ["192 kbps", "192k"],
  ["128 kbps", "128k"]
]

export default class extends Controller {
  static targets = ["modeSelect", "qualitySelect", "qualityLabel"]

  connect() {
    this.update()
  }

  update() {
    const isAudio = this.modeSelectTarget.value === "audio"
    const options = isAudio ? AUDIO_OPTIONS : VIDEO_OPTIONS
    const label   = isAudio ? "Bitrate" : "Qualidade"

    this.qualityLabelTarget.textContent = label

    const select = this.qualitySelectTarget
    const current = select.value
    select.innerHTML = options
      .map(([text, val]) => `<option value="${val}"${val === current ? " selected" : ""}>${text}</option>`)
      .join("")
  }
}
