class EventsController < ApplicationController
  def show
    @event = Event.find(params[:id])
    @comment = EventComment.new
  end
end
