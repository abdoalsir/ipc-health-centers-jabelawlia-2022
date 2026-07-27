"""
Project  : Infection Control Measures at the Level of the Referral Health Care
           Centers at Jabel Awlia Locality, Khartoum, Sudan – 2021–2022
Script   : Figure Generation (all figures)
Author   : Abdulrahman Sirelkhatim
Date     : April 2026
Input    : 1_data/cleaned/cleaned_data.xlsx
Output   : 5_figures/ directory (PNG, 300 DPI)

Figures produced:
    fig01_domain_compliance_overview.png
    fig02_hand_hygiene_items.png
    fig03_injection_safety_policy_items.png
    fig04_observed_injection_practices.png
    fig05_total_ipc_score_by_center.png
    fig06_training_gap_across_domains.png
    fig07_ppe_items.png
    fig08_environmental_cleaning_items.png
"""

import warnings
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

warnings.filterwarnings("ignore")

DATA_PATH = "1_data/cleaned/cleaned_data.xlsx"
FIGURES_DIR = "5_figures/"

plt.rcParams["font.family"] = "Times New Roman"
plt.rcParams["font.size"] = 11
plt.rcParams["figure.dpi"] = 200

BLUE = sns.color_palette("Blues_r", 6)
RED = "#d62728"
GREEN = "#2ca02c"


def save_fig(fig, filename):
    fig.savefig(FIGURES_DIR + filename, dpi=300, bbox_inches="tight")
    plt.close(fig)
    print(f"Saved: {filename}")


def remove_spines(ax):
    ax.spines["top"].set_visible(False)
    ax.spines["right"].set_visible(False)


def item_compliance_bar(ax, items, labels, title, colors=None):
    n = 11
    pcts = [df[col].sum() / n * 100 for col in items]
    bar_colors = colors or [RED if p < 50 else GREEN for p in pcts]
    order = sorted(range(len(pcts)), key=lambda i: pcts[i])
    sorted_labels = [labels[i] for i in order]
    sorted_pcts = [pcts[i] for i in order]
    sorted_colors = [bar_colors[i] for i in order]

    ax.barh(sorted_labels, sorted_pcts, color=sorted_colors)
    ax.axvline(50, color="gray", linestyle="--", linewidth=0.8, alpha=0.6)
    for i, v in enumerate(sorted_pcts):
        ax.text(v + 0.5, i, f"{v:.0f}%", va="center", fontsize=9)
    ax.set_xlabel("% of Centers Compliant")
    ax.set_title(title)
    ax.set_xlim(0, 115)
    remove_spines(ax)


df = pd.read_excel(DATA_PATH)
n = len(df)


# --- Figure 1: Domain compliance overview ---
domains = [
    "IPC Infrastructure",
    "HCW Safety",
    "Surveillance & Reporting",
    "Hand Hygiene",
    "PPE",
    "Injection Safety (Policy)",
    "Respiratory Hygiene",
    "Environmental Cleaning",
    "Device Reprocessing",
]
domain_max = [5, 9, 3, 6, 6, 7, 4, 8, 11]
score_cols = [
    "SCORE_Infrastructure",
    "SCORE_HCWSafety",
    "SCORE_Surveillance",
    "SCORE_HandHygiene",
    "SCORE_PPE",
    "SCORE_InjectionSafety",
    "SCORE_RespHygiene",
    "SCORE_EnvCleaning",
    "SCORE_DeviceReprocess",
]
compliance_pcts = [df[col].mean() / mx * 100 for col, mx in zip(score_cols, domain_max)]

order = sorted(range(len(compliance_pcts)), key=lambda i: compliance_pcts[i])
sorted_domains = [domains[i] for i in order]
sorted_pcts = [compliance_pcts[i] for i in order]
bar_colors = [RED if p < 50 else GREEN for p in sorted_pcts]

fig, ax = plt.subplots(figsize=(10, 6))
ax.barh(sorted_domains, sorted_pcts, color=bar_colors)
ax.axvline(
    50, color="gray", linestyle="--", linewidth=0.8, alpha=0.6, label="50% midpoint"
)
for i, v in enumerate(sorted_pcts):
    ax.text(v + 0.5, i, f"{v:.1f}%", va="center", fontsize=9)
ax.set_xlabel("Domain Compliance (%)")
ax.set_title(
    "IPC Compliance (%) by Domain — All 11 Referral Health Care Centers\n"
    "Jabel Awlia Locality, Khartoum, Sudan (2022)\n"
    "Mean Total Score = 13.09 / 58 (22.6%)"
)
ax.set_xlim(0, 120)
ax.legend(fontsize=9)
remove_spines(ax)
plt.tight_layout()
save_fig(fig, "fig01_domain_compliance_overview.png")


# --- Figure 2: Hand hygiene item-level compliance ---
hh_items = [
    "HH1_EducationOnHire",
    "HH3_CompetencyRequired",
    "HH2_EducationAnnually",
    "HH4_AuditAdherence",
    "HH5_AuditFeedback",
    "HH6_AlcoholRubPreferred",
]
hh_labels = [
    "Education on hire",
    "Competency demonstrated",
    "Education annually",
    "HH adherence audited",
    "Audit feedback to HCW",
    "ABHR policy promoted",
]

fig, ax = plt.subplots(figsize=(9, 4.5))
item_compliance_bar(
    ax, hh_items, hh_labels, "Hand Hygiene: Item-Level Compliance (% of 11 Centers)"
)
plt.tight_layout()
save_fig(fig, "fig02_hand_hygiene_items.png")


# --- Figure 3: Injection safety policy item-level compliance ---
inj_items = [
    "INJ1_TrainOnHire",
    "INJ3_TrainNewProtocol",
    "INJ4_CompetencyRequired",
    "INJ2_TrainAnnually",
    "INJ5_AuditAdherence",
    "INJ6_AuditFeedback",
    "INJ7_NarcoticsPolicy",
]
inj_labels = [
    "Training on hire",
    "Training for new protocols",
    "Competency demonstrated",
    "Training annually",
    "Injection practice audited",
    "Audit feedback to HCW",
    "Narcotics access policy",
]

fig, ax = plt.subplots(figsize=(9, 5))
item_compliance_bar(
    ax,
    inj_items,
    inj_labels,
    "Injection Safety (Policy): Item-Level Compliance (% of 11 Centers)",
)
plt.tight_layout()
save_fig(fig, "fig03_injection_safety_policy_items.png")


# --- Figure 4: Observed injection practices ---
oi_items = [
    "OI1_AsepticTechnique",
    "OI2_SingleUseNeedle",
    "OI4_NewNeedleForDose",
    "OI5_SingleDoseVials",
    "OI6_MultiDoseDated",
    "OI7_MultiDoseCentralised",
    "OI8_SharpsSafeDisposal",
    "OI9_SharpContainersDisposed",
    "OI10_ControlledSubstLocked",
    "OI3_SeptumDisinfected",
]
oi_labels = [
    "Aseptic technique used",
    "Single-use needle/syringe",
    "New needle each dose",
    "Single-dose vials per patient",
    "Multi-dose vials dated",
    "Multi-dose vials centralised",
    "Sharps in puncture-resistant containers",
    "Sharps containers disposed correctly",
    "Controlled substances locked",
    "Vial septum disinfected with alcohol",
]

fig, ax = plt.subplots(figsize=(10, 6))
item_compliance_bar(
    ax,
    oi_items,
    oi_labels,
    f"Observed Injection Practices (% of {n} Centers)\n"
    f"Mean Observed Score = {df['OBS_INJ_Score'].mean():.2f} / 10",
)
plt.tight_layout()
save_fig(fig, "fig04_observed_injection_practices.png")


# --- Figure 5: Total IPC score by center ---
fig, ax = plt.subplots(figsize=(12, 5))
bars = ax.bar(df["Center_Name"], df["SCORE_TOTAL"], color=BLUE[1])
for bar, v in zip(bars, df["SCORE_TOTAL"]):
    ax.text(
        bar.get_x() + bar.get_width() / 2,
        v + 0.1,
        str(int(v)),
        ha="center",
        va="bottom",
        fontsize=9,
    )
ax.axhline(29, color=RED, linestyle="--", linewidth=1.2, label="50% midpoint (29 pts)")
ax.axhline(
    df["SCORE_TOTAL"].mean(),
    color="orange",
    linestyle="-.",
    linewidth=1.2,
    label=f"Mean = {df['SCORE_TOTAL'].mean():.1f}",
)
ax.set_ylabel("Total IPC Score (0–58)")
ax.set_title(
    "Total IPC Checklist Score by Referral Health Care Center\n"
    "Jabel Awlia Locality (2022) — Maximum Possible Score = 58"
)
ax.set_ylim(0, 40)
ax.legend(fontsize=9)
plt.xticks(rotation=35, ha="right")
remove_spines(ax)
plt.tight_layout()
save_fig(fig, "fig05_total_ipc_score_by_center.png")


# --- Figure 6: Training gap — initial vs annual training across all training domains ---
# Computes actual compliance from data columns, no hardcoding
training_domains = ["Hand Hygiene", "PPE", "Injection Safety", "Environmental Cleaning"]
on_hire_cols = [
    "HH1_EducationOnHire",
    "PPE1_TrainOnHire",
    "INJ1_TrainOnHire",
    "EC2_TrainOnHire",
]
annual_cols = [
    "HH2_EducationAnnually",
    "PPE2_TrainAnnually",
    "INJ2_TrainAnnually",
    "EC3_TrainAnnually",
]

hire_pcts = [df[col].mean() * 100 for col in on_hire_cols]
annual_pcts = [df[col].mean() * 100 for col in annual_cols]

x = np.arange(len(training_domains))
width = 0.35

fig, ax = plt.subplots(figsize=(9, 5))
b1 = ax.bar(
    x - width / 2, hire_pcts, width, label="On hire / prior to care", color=BLUE[1]
)
b2 = ax.bar(x + width / 2, annual_pcts, width, label="Annual refresher", color=RED)
for bar, v in zip(b1, hire_pcts):
    ax.text(
        bar.get_x() + bar.get_width() / 2, v + 0.5, f"{v:.0f}%", ha="center", fontsize=9
    )
for bar, v in zip(b2, annual_pcts):
    ax.text(
        bar.get_x() + bar.get_width() / 2, v + 0.5, f"{v:.0f}%", ha="center", fontsize=9
    )
ax.set_xticks(x)
ax.set_xticklabels(training_domains)
ax.set_ylabel("% of Centers Compliant")
ax.set_title(
    "The Training Gap: Initial Training (100%) vs Annual Refresher (0%)\n"
    "Consistent Across All Domains — Jabel Awlia Referral Centers (2022)"
)
ax.set_ylim(0, 120)
ax.legend(fontsize=9)
remove_spines(ax)
plt.tight_layout()
save_fig(fig, "fig06_training_gap_across_domains.png")


# --- Figure 7: PPE item-level compliance ---
ppe_items = [
    "PPE1_TrainOnHire",
    "PPE3_TrainNewEquipment",
    "PPE4_CompetencyRequired",
    "PPE2_TrainAnnually",
    "PPE5_AuditAdherence",
    "PPE6_AuditFeedback",
]
ppe_labels = [
    "Training on hire",
    "Training for new equipment",
    "Competency demonstrated",
    "Training annually",
    "PPE adherence audited",
    "Audit feedback to HCW",
]

fig, ax = plt.subplots(figsize=(9, 4.5))
item_compliance_bar(
    ax,
    ppe_items,
    ppe_labels,
    "Personal Protective Equipment (PPE): Item-Level Compliance (% of 11 Centers)",
)
plt.tight_layout()
save_fig(fig, "fig07_ppe_items.png")


# --- Figure 8: Environmental cleaning item-level compliance ---
ec_items = [
    "EC4_TrainNewEquipment",
    "EC5_CompetencyRequired",
    "EC1_WrittenCleaningPolicy",
    "EC2_TrainOnHire",
    "EC3_TrainAnnually",
    "EC6_AuditAdherence",
    "EC7_AuditFeedback",
    "EC8_SpillPolicy",
]
ec_labels = [
    "Training for new equipment",
    "Competency demonstrated",
    "Written cleaning policy",
    "Training on hire",
    "Training annually",
    "Cleaning audited routinely",
    "Audit feedback to HCW",
    "Blood/body fluid spill policy",
]

fig, ax = plt.subplots(figsize=(9, 5.5))
item_compliance_bar(
    ax,
    ec_items,
    ec_labels,
    "Environmental Cleaning: Item-Level Compliance (% of 11 Centers)",
)
plt.tight_layout()
save_fig(fig, "fig08_environmental_cleaning_items.png")

print(f"\nAll figures saved to: {FIGURES_DIR}")
