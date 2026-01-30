class AttendancesController < ApplicationController
  before_action :authenticate_user!

  def create
    # 1. Find the Post this comment belongs to
    @event = Event.find(params[:event_id])

    # 2. Build the comment associated with the Post
    @attendance = @event.attendances.build(attendance_params)

    if @attendance.save
      redirect_to events_path, notice: "Attendance added!"
    else
      redirect_to events_path, alert: "Attendance could not be added."
    end
  end

  private

  def attendance_params
    params.require(:attendance).permit(:attendee_id)
  end
end
