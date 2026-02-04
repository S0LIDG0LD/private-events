class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    # Now params[:id] will work because of the 'resources' route!
    @user = User.find(params[:id])
    # These associations work because of the has_many relationships in your User model
    @attended_events = @user.attended_events.all
    @created_events = @user.events.all

    # Add this line to fetch the invitations
    @invited_events = @user.invited_events
  end
end
