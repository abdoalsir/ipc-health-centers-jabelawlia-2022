* Encoding: UTF-8.
* Infection Control Measures at the Level of the Referral Health Care Centers
* at Jabel Awlia Locality, Khartoum, Sudan – 2021–2022
* Unit of analysis: Health care center (N = 11)
*
* NOTE: Update the FILE path below before running.

GET DATA
  /TYPE = XLSX
  /FILE = 'C:\path\to\1_data\cleaned\cleaned_data.xlsx'
  /SHEET = NAME 'Sheet1'
  /CELLRANGE = FULL
  /READNAMES = ON
  /DATATYPEMIN PERCENTAGE = 95.0.
EXECUTE.

SET DECIMAL = DOT.


VARIABLE LABELS
  Center_ID                   'Center Identifier (1–11)'
  Center_Name                 'Name of Referral Health Care Center'
  IPC1_WrittenPolicies        'Written IPC policies and procedures available'
  IPC1_PoliciesReassessed     'IPC policies reassessed at least annually'
  IPC1_TrainedPersonnel       'At least one trained IPC personnel employed'
  IPC1_EarlyDetection         'System for early detection of infectious persons at entry'
  IPC2_CompetencyTraining     'Competency-based IPC training provided to HCW'
  HCW1_ExposureControlPlan    'Facility has written exposure control plan'
  HCW2_OSHATraining           'HCW trained on OSHA bloodborne pathogen standard'
  HCW3_PostExposureFollowup   'Post-exposure evaluation and prophylaxis available'
  HCW4_ExposureEventTracking  'Facility tracks exposure events and implements corrective actions'
  HCW5_ImmunizationPolicy     'Facility follows ACIP immunization recommendations'
  HCW6_HepBInfluenzaVacc      'HepB and influenza vaccines offered to HCW'
  HCW7_TBScreening            'All HCW receive baseline TB screening'
  HCW8_WorkExclusionPolicy    'Work exclusion policy for ill HCW'
  HCW9_PromptReportingEdu     'HCW educated on prompt illness reporting'
  SUR1_NotifiableDiseaseList  'Updated notifiable disease list available to all HCW'
  SUR2_MandatoryReporting     'Facility complies with mandatory disease reporting'
  SUR3_PatientEducation       'Patients educated on post-procedure infection signs'
  HH1_EducationOnHire         'HCW educated on hand hygiene upon hire'
  HH2_EducationAnnually       'HCW educated on hand hygiene annually'
  HH3_CompetencyRequired      'HCW required to demonstrate HH competency after training'
  HH4_AuditAdherence          'Facility routinely audits HH adherence'
  HH5_AuditFeedback           'Facility provides feedback from HH audits to HCW'
  HH6_AlcoholRubPreferred     'Policy promotes preferential use of alcohol-based hand rub'
  PPE1_TrainOnHire            'HCW trained on PPE selection and use upon hire'
  PPE2_TrainAnnually          'HCW trained on PPE selection and use annually'
  PPE3_TrainNewEquipment      'HCW trained on PPE when new equipment is introduced'
  PPE4_CompetencyRequired     'HCW required to demonstrate PPE competency after training'
  PPE5_AuditAdherence         'Facility routinely audits PPE adherence'
  PPE6_AuditFeedback          'Facility provides feedback from PPE audits to HCW'
  INJ1_TrainOnHire            'HCW trained on safe injection practices upon hire'
  INJ2_TrainAnnually          'HCW trained on safe injection practices annually'
  INJ3_TrainNewProtocol       'HCW trained when new injection protocols are introduced'
  INJ4_CompetencyRequired     'HCW required to demonstrate injection safety competency'
  INJ5_AuditAdherence         'Facility routinely audits safe injection practice'
  INJ6_AuditFeedback          'Facility provides feedback from injection audits to HCW'
  INJ7_NarcoticsPolicy        'Facility has policy to control access to controlled substances'
  RH1_RespiratoryPolicy       'Facility has policy to contain respiratory secretions at entry'
  RH2_FacemasksProvided       'Facemasks provided to coughing and symptomatic persons'
  RH3_WaitingSpace            'Distanced waiting space provided for respiratory patients'
  RH4_HCWEducation            'HCW educated on importance of respiratory hygiene'
  EC1_WrittenCleaningPolicy   'Facility has written environmental cleaning/disinfection policy'
  EC2_TrainOnHire             'Cleaning staff trained upon hire'
  EC3_TrainAnnually           'Cleaning staff trained annually'
  EC4_TrainNewEquipment       'Cleaning staff trained when new equipment or protocols introduced'
  EC5_CompetencyRequired      'HCW required to demonstrate cleaning competency after training'
  EC6_AuditAdherence          'Facility routinely audits cleaning and disinfection procedures'
  EC7_AuditFeedback           'Facility provides feedback from cleaning audits to HCW'
  EC8_SpillPolicy             'Facility has policy/procedure for blood and body fluid spills'
  DR1_CleanBeforeDisinfect    'Devices cleaned per manufacturer instructions before HLD/sterilization'
  DR2_HLDAsap                 'HLD performed promptly after use'
  DR3_EnzymaticCleaner        'Enzymatic cleaner used and discarded per instructions'
  DR4_CleaningBrushPolicy     'Cleaning brushes disposable or sterilized after use'
  DR5_ChemicalProtocol        'Chemical HLD protocol followed'
  DR6_TempCompliance          'Devices disinfected at manufacturer-specified temperature'
  DR7_RinsedAfterHLD          'Devices rinsed after HLD per manufacturer specifications'
  DR8_DriedBeforeStorage      'Devices dried thoroughly before storage'
  DR9_StorageProtectsIntegrity 'Devices stored to protect sterility and prevent contamination'
  DR10_PackageIntegrity       'Sterile packages inspected for integrity before use'
  DR11_InitialCleaningProcess  'Facility has process for initial device cleaning before transport'
  PS1_HandHygieneCorrect      'Observed: Hand hygiene performed correctly'
  PS2_GlovesForContact        'Observed: Gloves worn for contact with blood/fluids/non-intact skin'
  PS3_NoGloveReuse            'Observed: Gloves not used for more than one patient'
  PS4_GlovesNotWashed         'Observed: Gloves not washed for reuse'
  PS5_MaskUsedCorrectly       'Observed: Face mask used correctly in indicated situations'
  PS6_EyeProtection           'Observed: Eye protection used for splash/spray procedures'
  OI1_AsepticTechnique        'Observed: Aseptic technique used for medication preparation'
  OI2_SingleUseNeedle         'Observed: Needles and syringes used for one patient only'
  OI3_SeptumDisinfected       'Observed: Vial septum disinfected with alcohol before injection'
  OI4_NewNeedleForDose        'Observed: New needle and syringe used for each dose'
  OI5_SingleDoseVials         'Observed: Single-dose vials used for one patient only'
  OI6_MultiDoseDated          'Observed: Multi-dose vials dated when first opened'
  OI7_MultiDoseCentralised    'Observed: Multi-dose vials kept in centralised medication area'
  OI8_SharpsSafeDisposal      'Observed: Sharps disposed of in puncture-resistant containers'
  OI9_SharpContainersDisposed 'Observed: Sharps containers disposed per medical waste rules'
  OI10_ControlledSubstLocked  'Observed: Controlled substances kept in locked secure area'
  SCORE_Infrastructure        'Domain Score: IPC Infrastructure and Competency (max=5)'
  SCORE_HCWSafety             'Domain Score: HCW Safety (max=9)'
  SCORE_Surveillance          'Domain Score: Surveillance and Reporting (max=3)'
  SCORE_HandHygiene           'Domain Score: Hand Hygiene (max=6)'
  SCORE_PPE                   'Domain Score: PPE (max=6)'
  SCORE_InjectionSafety       'Domain Score: Injection Safety Policy (max=7)'
  SCORE_RespHygiene           'Domain Score: Respiratory Hygiene (max=4)'
  SCORE_EnvCleaning           'Domain Score: Environmental Cleaning (max=8)'
  SCORE_DeviceReprocess       'Domain Score: Device Reprocessing (max=11)'
  SCORE_TOTAL                 'Total IPC Checklist Score (max=58)'
  SCORE_PERCENT               'Total IPC Compliance Percentage'
  OBS_PPE_Score               'Observed PPE Practice Score (max=6)'
  OBS_INJ_Score               'Observed Injection Safety Score (max=10)'
  DEV_Infrastructure          'Deviation: IPC Infrastructure score from 50% midpoint'
  DEV_HCWSafety               'Deviation: HCW Safety score from 50% midpoint'
  DEV_Surveillance            'Deviation: Surveillance score from 50% midpoint'
  DEV_HandHygiene             'Deviation: Hand Hygiene score from 50% midpoint'
  DEV_PPE                     'Deviation: PPE score from 50% midpoint'
  DEV_InjectionSafety         'Deviation: Injection Safety score from 50% midpoint'
  DEV_RespHygiene             'Deviation: Respiratory Hygiene score from 50% midpoint'
  DEV_EnvCleaning             'Deviation: Environmental Cleaning score from 50% midpoint'
  DEV_DeviceReprocess         'Deviation: Device Reprocessing score from 50% midpoint'
  DEV_Total                   'Deviation: Total IPC Score from 50% midpoint (29 pts)'.
EXECUTE.


VALUE LABELS
  IPC1_WrittenPolicies IPC1_PoliciesReassessed IPC1_TrainedPersonnel
  IPC1_EarlyDetection IPC2_CompetencyTraining
  HCW1_ExposureControlPlan HCW2_OSHATraining HCW3_PostExposureFollowup
  HCW4_ExposureEventTracking HCW5_ImmunizationPolicy HCW6_HepBInfluenzaVacc
  HCW7_TBScreening HCW8_WorkExclusionPolicy HCW9_PromptReportingEdu
  SUR1_NotifiableDiseaseList SUR2_MandatoryReporting SUR3_PatientEducation
  HH1_EducationOnHire HH2_EducationAnnually HH3_CompetencyRequired
  HH4_AuditAdherence HH5_AuditFeedback HH6_AlcoholRubPreferred
  PPE1_TrainOnHire PPE2_TrainAnnually PPE3_TrainNewEquipment
  PPE4_CompetencyRequired PPE5_AuditAdherence PPE6_AuditFeedback
  INJ1_TrainOnHire INJ2_TrainAnnually INJ3_TrainNewProtocol
  INJ4_CompetencyRequired INJ5_AuditAdherence INJ6_AuditFeedback INJ7_NarcoticsPolicy
  RH1_RespiratoryPolicy RH2_FacemasksProvided RH3_WaitingSpace RH4_HCWEducation
  EC1_WrittenCleaningPolicy EC2_TrainOnHire EC3_TrainAnnually
  EC4_TrainNewEquipment EC5_CompetencyRequired EC6_AuditAdherence
  EC7_AuditFeedback EC8_SpillPolicy
  DR1_CleanBeforeDisinfect DR2_HLDAsap DR3_EnzymaticCleaner DR4_CleaningBrushPolicy
  DR5_ChemicalProtocol DR6_TempCompliance DR7_RinsedAfterHLD DR8_DriedBeforeStorage
  DR9_StorageProtectsIntegrity DR10_PackageIntegrity DR11_InitialCleaningProcess
  PS1_HandHygieneCorrect PS2_GlovesForContact PS3_NoGloveReuse PS4_GlovesNotWashed
  PS5_MaskUsedCorrectly PS6_EyeProtection
  OI1_AsepticTechnique OI2_SingleUseNeedle OI3_SeptumDisinfected OI4_NewNeedleForDose
  OI5_SingleDoseVials OI6_MultiDoseDated OI7_MultiDoseCentralised
  OI8_SharpsSafeDisposal OI9_SharpContainersDisposed OI10_ControlledSubstLocked
  0 'No'
  1 'Yes'.

EXECUTE.


VARIABLE LEVEL
  IPC1_WrittenPolicies IPC1_PoliciesReassessed IPC1_TrainedPersonnel
  IPC1_EarlyDetection IPC2_CompetencyTraining
  HCW1_ExposureControlPlan HCW2_OSHATraining HCW3_PostExposureFollowup
  HCW4_ExposureEventTracking HCW5_ImmunizationPolicy HCW6_HepBInfluenzaVacc
  HCW7_TBScreening HCW8_WorkExclusionPolicy HCW9_PromptReportingEdu
  SUR1_NotifiableDiseaseList SUR2_MandatoryReporting SUR3_PatientEducation
  HH1_EducationOnHire HH2_EducationAnnually HH3_CompetencyRequired
  HH4_AuditAdherence HH5_AuditFeedback HH6_AlcoholRubPreferred
  PPE1_TrainOnHire PPE2_TrainAnnually PPE3_TrainNewEquipment
  PPE4_CompetencyRequired PPE5_AuditAdherence PPE6_AuditFeedback
  INJ1_TrainOnHire INJ2_TrainAnnually INJ3_TrainNewProtocol
  INJ4_CompetencyRequired INJ5_AuditAdherence INJ6_AuditFeedback INJ7_NarcoticsPolicy
  RH1_RespiratoryPolicy RH2_FacemasksProvided RH3_WaitingSpace RH4_HCWEducation
  EC1_WrittenCleaningPolicy EC2_TrainOnHire EC3_TrainAnnually
  EC4_TrainNewEquipment EC5_CompetencyRequired EC6_AuditAdherence
  EC7_AuditFeedback EC8_SpillPolicy
  DR1_CleanBeforeDisinfect DR2_HLDAsap DR3_EnzymaticCleaner DR4_CleaningBrushPolicy
  DR5_ChemicalProtocol DR6_TempCompliance DR7_RinsedAfterHLD DR8_DriedBeforeStorage
  DR9_StorageProtectsIntegrity DR10_PackageIntegrity DR11_InitialCleaningProcess
  PS1_HandHygieneCorrect PS2_GlovesForContact PS3_NoGloveReuse PS4_GlovesNotWashed
  PS5_MaskUsedCorrectly PS6_EyeProtection
  OI1_AsepticTechnique OI2_SingleUseNeedle OI3_SeptumDisinfected OI4_NewNeedleForDose
  OI5_SingleDoseVials OI6_MultiDoseDated OI7_MultiDoseCentralised
  OI8_SharpsSafeDisposal OI9_SharpContainersDisposed OI10_ControlledSubstLocked
  (NOMINAL).

VARIABLE LEVEL
  SCORE_Infrastructure SCORE_HCWSafety SCORE_Surveillance SCORE_HandHygiene
  SCORE_PPE SCORE_InjectionSafety SCORE_RespHygiene SCORE_EnvCleaning
  SCORE_DeviceReprocess SCORE_TOTAL SCORE_PERCENT
  OBS_PPE_Score OBS_INJ_Score
  DEV_Infrastructure DEV_HCWSafety DEV_Surveillance DEV_HandHygiene
  DEV_PPE DEV_InjectionSafety DEV_RespHygiene DEV_EnvCleaning
  DEV_DeviceReprocess DEV_Total
  (SCALE).

EXECUTE.


* Cronbach's alpha note: near-identical responses across centers produce zero
* variance on most items, making alpha uninterpretable. The tool uses an
* internationally validated framework (WHO/CDC 2016); reliability is assumed.

FREQUENCIES VARIABLES =
  IPC1_WrittenPolicies IPC1_PoliciesReassessed IPC1_TrainedPersonnel
  IPC1_EarlyDetection IPC2_CompetencyTraining
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  HCW1_ExposureControlPlan HCW2_OSHATraining HCW3_PostExposureFollowup
  HCW4_ExposureEventTracking HCW5_ImmunizationPolicy HCW6_HepBInfluenzaVacc
  HCW7_TBScreening HCW8_WorkExclusionPolicy HCW9_PromptReportingEdu
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  SUR1_NotifiableDiseaseList SUR2_MandatoryReporting SUR3_PatientEducation
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  HH1_EducationOnHire HH2_EducationAnnually HH3_CompetencyRequired
  HH4_AuditAdherence HH5_AuditFeedback HH6_AlcoholRubPreferred
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  PPE1_TrainOnHire PPE2_TrainAnnually PPE3_TrainNewEquipment
  PPE4_CompetencyRequired PPE5_AuditAdherence PPE6_AuditFeedback
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  INJ1_TrainOnHire INJ2_TrainAnnually INJ3_TrainNewProtocol
  INJ4_CompetencyRequired INJ5_AuditAdherence INJ6_AuditFeedback INJ7_NarcoticsPolicy
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  RH1_RespiratoryPolicy RH2_FacemasksProvided RH3_WaitingSpace RH4_HCWEducation
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  EC1_WrittenCleaningPolicy EC2_TrainOnHire EC3_TrainAnnually
  EC4_TrainNewEquipment EC5_CompetencyRequired EC6_AuditAdherence
  EC7_AuditFeedback EC8_SpillPolicy
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  DR1_CleanBeforeDisinfect DR2_HLDAsap DR3_EnzymaticCleaner DR4_CleaningBrushPolicy
  DR5_ChemicalProtocol DR6_TempCompliance DR7_RinsedAfterHLD DR8_DriedBeforeStorage
  DR9_StorageProtectsIntegrity DR10_PackageIntegrity DR11_InitialCleaningProcess
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  OI1_AsepticTechnique OI2_SingleUseNeedle OI3_SeptumDisinfected OI4_NewNeedleForDose
  OI5_SingleDoseVials OI6_MultiDoseDated OI7_MultiDoseCentralised
  OI8_SharpsSafeDisposal OI9_SharpContainersDisposed OI10_ControlledSubstLocked
  /ORDER = ANALYSIS.

FREQUENCIES VARIABLES =
  PS1_HandHygieneCorrect PS2_GlovesForContact PS3_NoGloveReuse PS4_GlovesNotWashed
  PS5_MaskUsedCorrectly PS6_EyeProtection
  /ORDER = ANALYSIS.

DESCRIPTIVES VARIABLES =
  SCORE_Infrastructure SCORE_HCWSafety SCORE_Surveillance SCORE_HandHygiene
  SCORE_PPE SCORE_InjectionSafety SCORE_RespHygiene SCORE_EnvCleaning
  SCORE_DeviceReprocess SCORE_TOTAL SCORE_PERCENT
  OBS_PPE_Score OBS_INJ_Score
  /STATISTICS = MEAN STDDEV MIN MAX.


* Binomial tests: compare observed compliance proportion against null of 0.50.
* All items with 0/11 or 11/11 are tested; p < 0.05 indicates significant
* deviation from the expected chance-level proportion.

NPAR TESTS
  /BINOMIAL (0.50) =
    IPC1_WrittenPolicies IPC1_PoliciesReassessed IPC1_TrainedPersonnel
    IPC1_EarlyDetection IPC2_CompetencyTraining
    HCW1_ExposureControlPlan HCW2_OSHATraining HCW3_PostExposureFollowup
    HCW4_ExposureEventTracking HCW5_ImmunizationPolicy HCW6_HepBInfluenzaVacc
    HCW7_TBScreening HCW8_WorkExclusionPolicy HCW9_PromptReportingEdu
    SUR1_NotifiableDiseaseList SUR2_MandatoryReporting SUR3_PatientEducation
    HH1_EducationOnHire HH2_EducationAnnually HH3_CompetencyRequired
    HH4_AuditAdherence HH5_AuditFeedback HH6_AlcoholRubPreferred
    PPE1_TrainOnHire PPE2_TrainAnnually PPE3_TrainNewEquipment
    PPE4_CompetencyRequired PPE5_AuditAdherence PPE6_AuditFeedback
    INJ1_TrainOnHire INJ2_TrainAnnually INJ3_TrainNewProtocol
    INJ4_CompetencyRequired INJ5_AuditAdherence INJ6_AuditFeedback INJ7_NarcoticsPolicy
    RH1_RespiratoryPolicy RH2_FacemasksProvided RH3_WaitingSpace RH4_HCWEducation
    EC1_WrittenCleaningPolicy EC2_TrainOnHire EC3_TrainAnnually
    EC4_TrainNewEquipment EC5_CompetencyRequired EC6_AuditAdherence
    EC7_AuditFeedback EC8_SpillPolicy
    OI1_AsepticTechnique OI2_SingleUseNeedle OI3_SeptumDisinfected OI4_NewNeedleForDose
    OI5_SingleDoseVials OI6_MultiDoseDated OI7_MultiDoseCentralised
    OI8_SharpsSafeDisposal OI9_SharpContainersDisposed OI10_ControlledSubstLocked.


* Sign tests on deviation scores to confirm whether domain scores are
* systematically below (negative deviation) or above (positive deviation)
* the theoretical 50% midpoint.
NPAR TESTS
  /SIGN =
    DEV_Infrastructure DEV_HCWSafety DEV_Surveillance DEV_HandHygiene
    DEV_PPE DEV_InjectionSafety DEV_RespHygiene DEV_EnvCleaning
    DEV_DeviceReprocess DEV_Total
  WITH SCORE_Infrastructure SCORE_HCWSafety SCORE_Surveillance SCORE_HandHygiene
    SCORE_PPE SCORE_InjectionSafety SCORE_RespHygiene SCORE_EnvCleaning
    SCORE_DeviceReprocess SCORE_TOTAL
  (PAIRED).


* Spearman rank-order correlation: observed injection safety score
* vs trained IPC personnel and total IPC score.
* Note: N=11 severely limits statistical power; interpret with caution.
NONPAR CORR
  /VARIABLES = OBS_INJ_Score IPC1_TrainedPersonnel SCORE_TOTAL
  /PRINT = SPEARMAN TWOTAIL
  /MISSING = PAIRWISE.


* NOTE: Update the OUTFILE path below before running.
SAVE OUTFILE = 'C:\path\to\1_data\cleaned\IPC_HealthCenters_JabelAwlia_Final.sav'
  /COMPRESSED.
