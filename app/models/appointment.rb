class Appointment < ApplicationRecord
  # patient refers to the User with role 'patient'
  belongs_to :patient, class_name: 'User'
  
  # doctor refers to the User with role 'doctor'. It can be optional initially when waiting.
  belongs_to :doctor, class_name: 'User', optional: true
  
  validates :time_slot, presence: true
  validates :status, presence: true, inclusion: { in: %w[pending confirmed overridden completed] }
  
  # Ensure appointments for the same doctor don't overlap exactly
  validates :time_slot, uniqueness: { scope: :doctor_id, message: "is already taken by another appointment for this doctor" }, if: -> { doctor_id.present? }
end
