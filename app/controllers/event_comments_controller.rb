class EventCommentsController < ApplicationController
  def create
    @comment = EventComment.new(comment_params)
    @event = Event.find(params[:event_id])
    @comment.event = @event

    if @comment.save
      redirect_to @event
    else
      render 'events/show', status: :unprocessable_entity
    end
  end

  private

  def comment_params
    params.expect(event_comment: [:body])
  end
end
