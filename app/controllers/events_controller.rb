class EventsController < ApplicationController
  before_action :authenticate_user!, except: %i[ index show ] # This forces a redirect to login if not signed in
  before_action :set_event, only: %i[ edit update destroy ]

  # GET /events or /events.json
  def index
    @events = Event.public_events

    if user_signed_in?
      @events = @events.or(current_user.events.private_events)
                       .or(Event.where(id: current_user.invited_events.ids)) 
    end

    @future_events = @events.future.order(date: :asc)
    @past_events = @events.past.order(date: :desc)
  end

  # GET /events/1 or /events/1.json
  def show
    @event = Event.find(params[:id])

    if @event.private?
      unless user_signed_in?
        flash[:alert] = "You must sign in to view this private event"
        redirect_to new_user_session_path
        return
      end

      unless @event.creator == current_user || 
             @event.attendees.exists?(current_user.id) ||
             @event.invited_users.exists?(current_user.id)
      
        flash[:alert] = "You do not have permission to view this private event"
        redirect_to root_path
        return
      end
    end
  end

  # GET /events/new
  def new
    @event = Event.new(date: 1.day.from_now.beginning_of_day + 9.hours)
  end

  # GET /events/1/edit
  def edit
  end

  # POST /events or /events.json
  def create
    # @event = Event.new(event_params)
    @event = current_user.events.build(event_params)


    respond_to do |format|
      if @event.save
        format.html { redirect_to @event, notice: "Event was successfully created." }
        format.json { render :show, status: :created, location: @event }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /events/1 or /events/1.json
  def update
    respond_to do |format|
      if @event.update(event_params)
        format.html { redirect_to @event, notice: "Event was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @event }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @event.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /events/1 or /events/1.json
  def destroy
    @event.destroy!

    respond_to do |format|
      format.html { redirect_to events_path, notice: "Event was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_event
      @event = current_user.events.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def event_params
      params.expect(event: [ :name, :location, :date, :private ])
    end
end
