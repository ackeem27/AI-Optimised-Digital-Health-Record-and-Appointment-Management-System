class AppointmentSchedulerService
  # Automatically schedules appointments based on priority
  
  # Configuration: Start appointments at 9:00 AM, in 30 minute chunks
  APPOINTMENT_DURATION = 30.minutes
  
  def self.schedule_patients(start_time = Time.current.beginning_of_day + 9.hours)
    # Get the sorted queue
    queue = QueueManagerService.current_queue
    
    available_time = if start_time < Time.current
                       # If 9 AM has passed, start from the next half-hour interval
                       next_available_slot(Time.current)
                     else
                       start_time
                     end

    # Fetch all available doctors
    doctors = User.where(role: 'doctor').to_a

    return if doctors.empty? || queue.empty?

    # Assign earliest available time slots to highest priority patients
    queue.each do |record|
      # Skip if patient already has a pending or confirmed appointment
      next if Appointment.exists?(patient_id: record.user_id, status: ['pending', 'confirmed'])

      # Assign cyclically to doctors (simple load balancing)
      assigned_doctor = doctors.first
      doctors.rotate! # move the first doctor to the back of the line
      
      # Determine non-overlapping time slot for this doctor
      # This is a basic algorithm: check if doctor is free at available_time
      # For a real system we'd check overlapping appointments in DB
      while Appointment.exists?(doctor_id: assigned_doctor.id, time_slot: available_time)
        available_time += APPOINTMENT_DURATION
      end

      # Create appointment
      Appointment.create!(
        patient_id: record.user_id,
        doctor_id: assigned_doctor.id,
        time_slot: available_time,
        status: 'pending' # Receptionist can confirm later
      )

      available_time += APPOINTMENT_DURATION
    end
  end

  private

  # Helper method to round up to nearest half hour
  def self.next_available_slot(time)
    min = time.min
    if min == 0
      time
    elsif min <= 30
      time.change(min: 30)
    else
      time.beginning_of_hour + 1.hour
    end
  end
end
