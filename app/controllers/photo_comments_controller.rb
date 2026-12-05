class PhotoCommentsController < ApplicationController
  def create
    @comment = PhotoComment.new(comment_params)
    @photo = Photo.find(params[:photo_id])
    @comment.photo = @photo

    if @comment.save
      redirect_to @photo
    else
      render 'photos/show', status: :unprocessable_entity
    end
  end

  private

  def comment_params
    params.expect(photo_comment: [:body])
  end
end
