class EnhancedPatientMenu {
  static const String mainMenu = '''
Patient Management System
=======================

1. Patient Registration & Updates
   - Register New Patient
   - Update Patient Information
   - View Patient Details
   - Manage Emergency Contacts

2. Medical Records
   - Record Vital Signs
   - Add Medical History
   - View Medical History
   - Manage Medications
   - Record Lab Results
   - Upload Diagnostic Reports

3. Visit Management
   - Schedule Appointment
   - Check-in Patient
   - Record Admission
   - Record Discharge
   - View Appointment History

4. Clinical Care
   - Record Vital Signs
   - Prescribe Medication
   - Order Lab Tests
   - View Lab Results
   - Add Treatment Notes

5. Reports & Summaries
   - Patient Summary
   - Medical History Report
   - Admission History
   - Treatment Timeline
   - Medication History

6. Administrative
   - Manage Insurance Information
   - View Room Assignments
   - Update Contact Information
   - Print Patient Card

7. Quick Actions
   - Search Patient
   - View Currently Admitted
   - Today's Appointments
   - Recent Lab Results

0. Exit

Enter your choice: ''';

  static const String vitalSignsMenu = '''
Record Vital Signs
=================
1. Temperature
2. Blood Pressure
3. Heart Rate
4. Respiratory Rate
5. Oxygen Saturation
6. Record All Vitals
0. Back

Enter your choice: ''';

  static const String medicationMenu = '''
Medication Management
===================
1. Prescribe New Medication
2. Update Existing Prescription
3. Discontinue Medication
4. View Current Medications
5. View Medication History
6. Record Side Effects
7. Print Prescription
0. Back

Enter your choice: ''';

  static const String labResultsMenu = '''
Laboratory Results
================
1. Record New Lab Result
2. View Recent Results
3. Track Result History
4. Flag Abnormal Results
5. Print Lab Report
0. Back

Enter your choice: ''';
}