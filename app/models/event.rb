class Event < ApplicationRecord

  belongs_to :creator, class_name: "User"

  has_many :attendances, foreign_key: "attended_event_id", class_name: "Attendance", dependent: :destroy
  has_many :attendees, through: :attendances, foreign_key: "attendee_id", class_name: "User", dependent: :destroy  

  scope :past, -> { where "date < ?", Time.now }
  scope :future, -> { where "date >= ?", Time.now }
  
  # def self.past
  #   where("date < ?", Time.now)
  # end

  # def self.future
  #   where("date >= ?", Time.now)
  # end 

end
