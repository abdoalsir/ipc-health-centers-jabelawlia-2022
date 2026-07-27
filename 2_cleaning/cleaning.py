"""
Project  : Infection Control Measures at the Level of the Referral Health Care
           Centers at Jabel Awlia Locality, Khartoum, Sudan – 2021–2022
Script   : Data Cleaning & Recoding
Author   : Abdulrahman Sirelkhatim
Date     : April 2026
Input    : 1_data/raw/raw_data.xlsx
Output   : 1_data/cleaned/cleaned_data.xlsx

Note: The unit of analysis is the health care center (N=11), not individual
respondents. The raw file contains pre-scored binary checklist responses and
domain total scores. This script standardizes column names, adds a compliance
percent column, computes observed-practice scores, and creates deviation scores
for Sign Test analysis.
"""

import pandas as pd

RAW_PATH = "1_data/raw/raw_data.xlsx"
OUTPUT_PATH = "1_data/cleaned/cleaned_data.xlsx"

CHECKLIST_COLS = [
    "IPC1_WrittenPolicies",
    "IPC1_PoliciesReassessed",
    "IPC1_TrainedPersonnel",
    "IPC1_EarlyDetection",
    "IPC2_CompetencyTraining",
    "HCW1_ExposureControlPlan",
    "HCW2_OSHATraining",
    "HCW3_PostExposureFollowup",
    "HCW4_ExposureEventTracking",
    "HCW5_ImmunizationPolicy",
    "HCW6_HepBInfluenzaVacc",
    "HCW7_TBScreening",
    "HCW8_WorkExclusionPolicy",
    "HCW9_PromptReportingEdu",
    "SUR1_NotifiableDiseaseList",
    "SUR2_MandatoryReporting",
    "SUR3_PatientEducation",
    "HH1_EducationOnHire",
    "HH2_EducationAnnually",
    "HH3_CompetencyRequired",
    "HH4_AuditAdherence",
    "HH5_AuditFeedback",
    "HH6_AlcoholRubPreferred",
    "PPE1_TrainOnHire",
    "PPE2_TrainAnnually",
    "PPE3_TrainNewEquipment",
    "PPE4_CompetencyRequired",
    "PPE5_AuditAdherence",
    "PPE6_AuditFeedback",
    "INJ1_TrainOnHire",
    "INJ2_TrainAnnually",
    "INJ3_TrainNewProtocol",
    "INJ4_CompetencyRequired",
    "INJ5_AuditAdherence",
    "INJ6_AuditFeedback",
    "INJ7_NarcoticsPolicy",
    "RH1_RespiratoryPolicy",
    "RH2_FacemasksProvided",
    "RH3_WaitingSpace",
    "RH4_HCWEducation",
    "EC1_WrittenCleaningPolicy",
    "EC2_TrainOnHire",
    "EC3_TrainAnnually",
    "EC4_TrainNewEquipment",
    "EC5_CompetencyRequired",
    "EC6_AuditAdherence",
    "EC7_AuditFeedback",
    "EC8_SpillPolicy",
    "DR1_CleanBeforeDisinfect",
    "DR2_HLDAsap",
    "DR3_EnzymaticCleaner",
    "DR4_CleaningBrushPolicy",
    "DR5_ChemicalProtocol",
    "DR6_TempCompliance",
    "DR7_RinsedAfterHLD",
    "DR8_DriedBeforeStorage",
    "DR9_StorageProtectsIntegrity",
    "DR10_PackageIntegrity",
    "DR11_InitialCleaningProcess",
]

OBSERVED_PPE_COLS = [
    "PS1_HandHygieneCorrect",
    "PS2_GlovesForContact",
    "PS3_NoGloveReuse",
    "PS4_GlovesNotWashed",
    "PS5_MaskUsedCorrectly",
    "PS6_EyeProtection",
]

OBSERVED_INJ_COLS = [
    "OI1_AsepticTechnique",
    "OI2_SingleUseNeedle",
    "OI3_SeptumDisinfected",
    "OI4_NewNeedleForDose",
    "OI5_SingleDoseVials",
    "OI6_MultiDoseDated",
    "OI7_MultiDoseCentralised",
    "OI8_SharpsSafeDisposal",
    "OI9_SharpContainersDisposed",
    "OI10_ControlledSubstLocked",
]

DOMAIN_MAX = {
    "SCORE_Infrastructure": 5,
    "SCORE_HCWSafety": 9,
    "SCORE_Surveillance": 3,
    "SCORE_HandHygiene": 6,
    "SCORE_PPE": 6,
    "SCORE_InjectionSafety": 7,
    "SCORE_RespHygiene": 4,
    "SCORE_EnvCleaning": 8,
    "SCORE_DeviceReprocess": 11,
}

df = pd.read_excel(RAW_PATH)

for col in CHECKLIST_COLS + OBSERVED_PPE_COLS + OBSERVED_INJ_COLS:
    if col in df.columns:
        df[col] = df[col].astype("Int64")

# Recompute infrastructure score to include IPC2_CompetencyTraining (max=5)
infra_cols = [
    "IPC1_WrittenPolicies",
    "IPC1_PoliciesReassessed",
    "IPC1_TrainedPersonnel",
    "IPC1_EarlyDetection",
    "IPC2_CompetencyTraining",
]
df["SCORE_Infrastructure"] = df[infra_cols].sum(axis=1)

df["OBS_PPE_Score"] = df[OBSERVED_PPE_COLS].sum(axis=1)
df["OBS_INJ_Score"] = df[OBSERVED_INJ_COLS].sum(axis=1)

for domain, max_score in DOMAIN_MAX.items():
    midpoint = max_score / 2
    dev_col = domain.replace("SCORE_", "DEV_")
    df[dev_col] = df[domain] - midpoint

df["DEV_Total"] = df["SCORE_TOTAL"] - 29

for domain, max_score in DOMAIN_MAX.items():
    pct_col = domain.replace("SCORE_", "PCT_")
    df[pct_col] = (df[domain] / max_score * 100).round(1)

df["SCORE_PERCENT"] = (df["SCORE_TOTAL"] / 58 * 100).round(1)

df.to_excel(OUTPUT_PATH, index=False)
print(f"Saved: {OUTPUT_PATH}")
print(f"Shape: {df.shape[0]} centers x {df.shape[1]} columns")
print(f"Mean total IPC score: {df['SCORE_TOTAL'].mean():.2f} / 58")
print(f"Mean compliance: {df['SCORE_PERCENT'].mean():.1f}%")
print(f"Mean observed injection score: {df['OBS_INJ_Score'].mean():.2f} / 10")
