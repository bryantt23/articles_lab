class PhotosController < ApplicationController
  def show
    @photo = Photo.find(params[:id])
    @comment = PhotoComment.new
  end
end
