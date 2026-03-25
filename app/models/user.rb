class User < ApplicationRecord
  has_secure_password
  
  has_many :patient_records
  has_many :appointments_as_patient, class_name: 'Appointment', foreign_key: 'patient_id'
  has_many :appointments_as_doctor, class_name: 'Appointment', foreign_key: 'doctor_id'
  
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :role, presence: true, inclusion: { in: %w[patient receptionist doctor admin] }

  def patient?
    role == 'patient'
  end

  def doctor?
    role == 'doctor'
  end

  def receptionist?
    role == 'receptionist'
  end

  def admin?
    role == 'admin'
  end
end
