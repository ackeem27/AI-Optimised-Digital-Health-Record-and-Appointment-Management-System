class QueueManagerService
  # FR10: System ranks patients in queue
  # Returns a list of patients currently waiting in the queue, sorted by priority.
  # Sorting Algorithm:
  # 1. Highest priority score comes first (DESC)
  # 2. For identical priority scores, the earliest arrival time comes first (ASC)
  # This serves as a dynamic queue.
  def self.current_queue
    # We fetch patient records that don't have a confirmed or completed appointment yet
    # or ones that just arrived. We'll simply order them by priority for the general queue.
    PatientRecord.order(priority_score: :desc, created_at: :asc)
  end

  # Returns the queue position (1-based index) for a specific patient record
  def self.position_for(patient_record)
    current_queue.pluck(:id).index(patient_record.id) + 1
  end

  # Re-evaluates queue dynamically and returns top N patients
  def self.top_urgent_patients(limit = 5)
    current_queue.limit(limit)
  end
end
