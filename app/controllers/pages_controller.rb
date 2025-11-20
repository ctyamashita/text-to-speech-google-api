class PagesController < ApplicationController
  def home
    @podcast = Podcast.new()
  end
end
