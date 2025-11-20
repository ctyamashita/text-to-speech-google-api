class PodcastsController < ApplicationController
  def create
    @podcast = Podcast.create(podcast_params)

    AttachAudioService.call(@podcast)

    redirect_to podcast_path(@podcast)
  end

  def show
    @podcast = Podcast.find(params[:id])
  end

  def new
    @podcast = Podcast.new
  end

  def index
    @podcasts = Podcast.order(created_at: :desc)
  end

  private
  def podcast_params
    params.require(:podcast).permit(:transcript)
  end
end
