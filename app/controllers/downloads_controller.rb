class DownloadsController < ApplicationController
  def home
    @download  = Download.new(browser: "firefox", mode: "video", quality: "best")
    @downloads = Download.order(created_at: :desc).limit(3)
  end

  def index
    @downloads = Download.order(created_at: :desc)
  end

  def new
    redirect_to root_path
  end

  def create
    @download = Download.new(download_params.merge(status: "pending", log: ""))

    if @download.save
      DownloadJob.perform_later(@download.id)
      redirect_to download_path(@download)
    else
      @downloads = Download.order(created_at: :desc).limit(3)
      render :home, status: :unprocessable_entity
    end
  end

  def show
    @download = Download.find(params[:id])
  end

  def destroy
    Download.find(params[:id]).destroy
    redirect_to root_path, status: :see_other
  end

  private

  def download_params
    params.expect(download: [ :url, :browser, :mode, :quality ])
  end
end
