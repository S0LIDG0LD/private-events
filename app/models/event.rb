class Event < ApplicationRecord

  belongs_to :creator, class_name: "User"

  has_many :attendances, foreign_key: "attended_event_id", class_name: "Attendance", dependent: :destroy
  has_many :attendees, through: :attendances, source: :attendee  
  
  has_many :event_invitations, foreign_key: "event_id", class_name: "EventInvitation", dependent: :destroy
  has_many :invited_users, through: :event_invitations, source: :invitee

  scope :past, -> { where "date < ?", Time.now }
  scope :future, -> { where "date >= ?", Time.now }
  scope :public_events, -> { where private: false }
  scope :private_events, -> { where private: true }

  # scope :public_events, -> { where "private = ?", false }
  # scope :private_events, -> { where "private = ?", true }
  
  # def self.past
  #   where("date < ?", Time.now)
  # end

  # def self.future
  #   where("date >= ?", Time.now)
  # end 

end
