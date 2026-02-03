class EventInvitationsController < ApplicationController
  def create
    @event = Event.find(params[:event_id])
    @user = User.find(params[:invitee_id])

    unless @event.invited_users.Include?(@user) || @event.attendances.include?(@user)
      @event.event_invitations.create(invitee_id: @user.id)
      flash[:notice] = "Invitation sent to #{@user.email}!"
    else
      flash[:alert] = "You're already invited or attending this event!"
    end

    redirect_to @event
  end
end
