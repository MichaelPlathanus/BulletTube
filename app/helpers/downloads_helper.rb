module DownloadsHelper
  def log_line_class(line)
    if line.include?("ERROR") || line.include?("Falha")
      "log-error"
    elsif line.include?("WARNING")
      "log-warning"
    elsif line.include?("100%") || line.include?("sucesso")
      "log-success"
    elsif line.start_with?("[download]")
      "log-progress"
    else
      ""
    end
  end
end
