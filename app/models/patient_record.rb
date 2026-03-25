class PatientRecord < ApplicationRecord
  belongs_to :user
  
  validates :symptoms, presence: true
  validates :priority_level, presence: true, inclusion: { in: %w[HIGH MEDIUM LOW] }
  validates :priority_score, presence: true, numericality: { 
    only_integer: true, 
    greater_than_or_equal_to: 0, 
    less_than_or_equal_to: 100 
  }
end
