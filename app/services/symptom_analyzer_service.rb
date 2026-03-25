class SymptomAnalyzerService
  # Rule-based constants for symptom classification
  HIGH_PRIORITY_SYMPTOMS = [
    'chest pain', 'difficulty breathing', 'shortness of breath', 'unconscious', 
    'bleeding heavily', 'severe pain', 'stroke', 'heart attack', 'choking', 
    'seizure', 'suicidal'
  ].freeze

  MEDIUM_PRIORITY_SYMPTOMS = [
    'fever', 'vomiting', 'dizziness', 'moderate pain', 'broken bone', 
    'fracture', 'infection', 'head injury', 'abdominal pain', 'burn'
  ].freeze

  LOW_PRIORITY_SYMPTOMS = [
    'headache', 'cough', 'runny nose', 'sore throat', 'mild pain', 
    'rash', 'nausea', 'fatigue', 'muscle ache', 'cold', 'flu'
  ].freeze

  def initialize(symptoms_text)
    @symptoms_text = symptoms_text.to_s.downcase
  end

  def analyze
    # Start with default LOW priority
    priority_level = 'LOW'
    base_score = 10

    # We determine the highest matching priority level
    if match_symptoms?(HIGH_PRIORITY_SYMPTOMS)
      priority_level = 'HIGH'
      base_score = 90
    elsif match_symptoms?(MEDIUM_PRIORITY_SYMPTOMS)
      priority_level = 'MEDIUM'
      base_score = 50
    elsif match_symptoms?(LOW_PRIORITY_SYMPTOMS)
      priority_level = 'LOW'
      base_score = 30
    end

    # Generate a more dynamic score by calculating how many symptoms match
    # to differentiate between someone with 1 HIGH symptom vs 3 HIGH symptoms
    score_bump = calculate_score_bump(priority_level)
    
    final_score = [base_score + score_bump, 100].min

    {
      priority_level: priority_level,
      priority_score: final_score
    }
  end

  private

  # Check if any symptoms in the list exist in the patient's text
  def match_symptoms?(symptom_list)
    symptom_list.any? { |symptom| @symptoms_text.include?(symptom) }
  end

  # Adds a small bump for multiple symptoms found to make scores more dynamic
  def calculate_score_bump(level)
    case level
    when 'HIGH'
      matches = HIGH_PRIORITY_SYMPTOMS.count { |s| @symptoms_text.include?(s) }
      matches * 2 # up to 10 points bump
    when 'MEDIUM'
      matches = MEDIUM_PRIORITY_SYMPTOMS.count { |s| @symptoms_text.include?(s) }
      matches * 3 # up to 15-20 points bump
    else
      matches = LOW_PRIORITY_SYMPTOMS.count { |s| @symptoms_text.include?(s) }
      matches * 4 # up to 20-30 points bump
    end
  end
end
