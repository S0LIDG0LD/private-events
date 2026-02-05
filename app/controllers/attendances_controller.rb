class AttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    # 1. Find the Post this comment belongs to
    @event = Event.find(params[:event_id])

    # 2. Build the comment associated with the Post
    # @attendance = @event.attendances.build(attendance_params)

    # NEW: Instead of using attendance_params, explicitly set the attendee
    @attendance = @event.attendances.build(attendee: current_user)

    if @attendance.save
      # redirect_to events_path, notice: "Attendance added!"
      
      # NEW: Clean up the invitation since they are now attending
      EventInvitation.find_by(event: @event, invitee: current_user)&.destroy

      redirect_to @event, notice: "You are now on the guest list!"
    else
      # redirect_to events_path, alert: "Attendance could not be added."
      
      # PRO TIP: Show the actual error message (e.g., "Attendee is already attending")
      redirect_to @event, alert: @attendance.errors.full_messages.to_sentence
    end
  end

  def destroy
    @attendance = current_user.attendances.find(params[:id])
    @event = @attendance.attended_event

    @attendance.destroy

    if @event.private? && @event.creator != current_user
      redirect_to events_path, notice: "You are no longer attending this event!"
    else
      # redirect_to events_path, notice: "Attendance removed!
      redirect_to @event, notice: "You are no longer on attending this event!"
    end
  end

  private

  def attendance_params
    params.require(:attendance).permit(:attendee_id)
  end
end
