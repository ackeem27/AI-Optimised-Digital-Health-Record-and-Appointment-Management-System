# AI-Optimized Digital Health Record System (Core Intelligence)

This repository holds the core intelligence algorithms and models for our final year project. 
Since this is being set up by the group leader, the basic Rails directory structure (`app/models`, `app/services`, etc.) is provided to hold the Priority Logic, Scoring System, and Queue Sorting algorithms.

## Core Features Implemented:
1. **Symptom Analyzer Service**: Translates patient symptoms to priority levels and scores based on rule-based AI logic.
2. **Queue Manager Service**: Sorts patients in real-time based on priority scores and arrival times.
3. **Appointment Scheduler Service**: Assigns available time slots based on the patient queue.
4. **Base Models**: `User`, `PatientRecord`, and `Appointment` setup for integration.

## How to use this for the rest of the team:
- Ensure you have ruby and rails installed.
- You can scaffold a new rails app on top of this or copy these files into your fully generated rails app:
  - Move `app/models/*` to your models folder.
  - Move `app/services/*` to your services folder.
  - Apply the schema by copying the core columns from these models into your migrations.
