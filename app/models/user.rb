class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :events, foreign_key: "creator_id", class_name: "Event", dependent: :destroy

  has_many :attendances, foreign_key: "attendee_id", class_name: "Attendance", dependent: :destroy
  has_many :attended_events, through: :attendances, foreign_key: "attended_event_id", class_name: "Event", dependent: :destroy

  has_many :event_invitations, foreign_key: "attendee_id", class_name: "EventInvitation", dependent: :destroy
  has_many :invited_events, through: :event_invitations, foreign_key: "event_id", class_name: "Event", dependent: :destroy
end
