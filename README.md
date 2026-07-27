# Infection Control Measures at Referral Health Care Centers — Jabel Awlia Locality

## Khartoum State, Sudan – 2021–2022

**Study type:** Descriptive, facility-based cross-sectional study (total population coverage)

**Degree level:** MD (Clinical Medical Doctorate — Family Medicine, Sudan Medical Specializations Board)

**Institution:** Referral Health Care Centers, Jabel Awlia Locality, Khartoum State

**Sample size:** N = 11 referral health care centers (complete coverage of all functioning centers)

**Data analyst:** Abdulrahman Sirelkhatim

---

## Background

Healthcare-associated infections (HAIs) are the most common adverse events in health care
delivery systems worldwide, affecting up to 10% of admitted patients in developing countries
and contributing substantially to preventable morbidity, mortality, and healthcare costs.
Effective infection prevention and control (IPC) programs depend on a specific set of
structural prerequisites: written policies and procedures, a trained IPC officer, functional
surveillance systems, consistent hand hygiene practices, appropriate PPE use, safe injection
practices, respiratory hygiene protocols, environmental cleaning procedures, and proper
device reprocessing and sterilization.

In Sudan, the primary health care system is organized into hierarchical tiers; referral health
care centers represent the highest tier of primary care, providing curative, preventive, and
promotive services to large catchment populations. Jabel Awlia Locality — the southern gateway
of Khartoum State — covers 615 km² with a population of approximately 1.2 million, including
large proportions of internally displaced persons, and hosts 12 referral health care centers
(11 functioning at the time of this study, with one under maintenance).

Despite being the most resourced tier of primary care, no published study had previously
assessed whether these centers met the structural requirements for functional IPC programs.
This study provides a complete baseline assessment of all 11 functioning referral centers.

## Objectives

- Determine the status of IPC infrastructure at referral health care centers in Jabel
Awlia Locality
- Assess HCW safety measures, including exposure control, vaccination, and TB screening
- Evaluate surveillance and disease reporting systems
- Assess hand hygiene, PPE, injection safety, respiratory hygiene, and environmental
cleaning practices
- Evaluate device reprocessing and sterilization compliance

## Study Design & Methods

| Component | Detail |
|-----------|--------|
| Design | Descriptive, facility-based cross-sectional study |
| Setting | 11 referral health care centers, Jabel Awlia Locality, Khartoum |
| Unit of analysis | Health care center (N=11) |
| Sampling | Total population coverage — all 11 functioning referral centers assessed |
| Data collection | Standardized IPC checklist based on WHO/CDC IPC Assessment Framework (2016); completed by researcher via direct observation and interview with facility managers and responsible HCW (2022) |

**Checklist structure — 9 domains, 58 policy/structural items + 16 observed practice items:**

| Domain | Items | Max Score |
|--------|-------|-----------|
| 1. IPC Infrastructure & Competency | 5 | 5 |
| 2. HCW Safety | 9 | 9 |
| 3. Surveillance & Disease Reporting | 3 | 3 |
| 4. Hand Hygiene | 6 | 6 |
| 5. Personal Protective Equipment | 6 | 6 |
| 6. Injection Safety (Policy) | 7 | 7 |
| 7. Respiratory Hygiene | 4 | 4 |
| 8. Environmental Cleaning | 8 | 8 |
| 9. Device Reprocessing | 11 | 11 |
| **Total** | **58** | **58** |

Observed practices (direct observation, not scored in total): Patient safety/PPE (6 items),
Injection safety (10 items).

**Technical suite:**

| Tool | Purpose |
|------|---------|
| Python (pandas) | Data preparation, deviation score computation, observed practice scoring |
| IBM SPSS Statistics v26 | Descriptive statistics, binomial tests, sign tests, Spearman correlation |
| Python (matplotlib, seaborn) | Figure generation |
| Jupyter Notebook | Exploratory data analysis |

**Statistical methods:**

- **Descriptive:** Frequencies, percentages, means, SDs for all domain scores
- **Binomial tests:** Each binary checklist item tested against null proportion of 0.50;
p < 0.05 indicates compliance is significantly different from chance (either universally
absent or universally present)
- **Sign tests:** Applied to domain deviation scores (observed minus 50% midpoint) to
confirm whether each domain is systematically below or above the theoretical midpoint
- **Spearman rank-order correlation:** Observed injection safety score versus presence of
trained IPC personnel and total IPC score (exploratory; N=11 limits power)

## Dataset

| File | Description |
|------|-------------|
| `1_data/raw/raw_data.xlsx` | Pre-scored binary checklist data: 11 rows (centers) × 88 columns (checklist items + domain scores), compiled from paper checklists |
| `1_data/cleaned/cleaned_data.xlsx` | Cleaned dataset: infrastructure score recalculated to correct maximum (5), observed practice scores added, deviation scores and domain percentage columns computed |

> **Privacy note:** Data represents facility-level assessments, not individual patient or
HCW data. Center names are retained as identifiers (no anonymization required).

## Repository Structure

```text
ipc-health-centers-jabelawlia-2022/
│
├── README.md
├── .gitignore
├── .ls-lint.yml
├── .markdownlint.yml
├── .markdownlintignore
│
├── 1_data/
│   ├── raw/
│   │   └── raw_data.xlsx              ← excluded from version control (privacy)
│   └── cleaned/
│       └── cleaned_data.xlsx
│
├── 2_cleaning/
│   └── cleaning.py
│
├── 3_notebooks/
│   └── exploratory_analysis.ipynb
│
├── 4_analysis/
│   ├── full_analysis.sps
│   └── figures.py
│
├── 5_figures/
│   └── (8 figures)
│
└── 6_docs/
    └── results_chapter.docx
```

## Key Results

### Overall IPC Compliance

The mean total IPC score across all 11 centers was **13.09 out of 58** (SD=0.302),
corresponding to a mean compliance rate of **22.6%** (range 22.4–24.1%). The Sign Test
confirmed this was significantly below the theoretical 50% midpoint of 29 (p=0.001).
One center (Algalaa) scored 14/58 (24.1%); all others scored 13/58 (22.4%).

| IPC Domain | Items | Mean Score | Compliance (%) |
|------------|-------|-----------|----------------|
| IPC Infrastructure & Competency | 5 | 0.09 | 2.3% |
| HCW Safety | 9 | 0.00 | 0.0% |
| Surveillance & Reporting | 3 | 3.00 | **100.0%** |
| Hand Hygiene | 6 | 2.00 | 33.3% |
| PPE | 6 | 3.00 | 50.0% |
| Injection Safety (Policy) | 7 | 3.00 | 42.9% |
| Respiratory Hygiene | 4 | 0.00 | 0.0% |
| Environmental Cleaning | 8 | 2.00 | 25.0% |
| Device Reprocessing | 11 | 0.00 | 0.0% |
| **Total** | **58** | **13.09** | **22.6%** |

### IPC Infrastructure and Competency (2.3%)

None of the 11 centers had written IPC policies and procedures, had policies reassessed
annually, had an early detection system for infectious persons at entry, or provided
competency-based IPC training to HCW. The sole exception was Algalaa center (9.1%), which
employed at least one person with formal IPC training — the only structural differentiator
between centers.

### HCW Safety (0.0%)

Complete non-compliance across all 11 centers and all 9 criteria. No exposure control
plans, no OSHA bloodborne pathogen training, no post-exposure prophylaxis, no HCW
immunization programs (hepatitis B, influenza), no baseline TB screening, and no work
exclusion or illness reporting policies.

### Surveillance and Disease Reporting (100.0%)

The only domain of full compliance. All 11 centers maintained updated notifiable disease
lists, demonstrated compliance with mandatory reporting requirements, and educated patients
on post-procedure infection signs. This finding reflects integration with the national
disease surveillance system, which operates independently of facility-level IPC programs.

### The Training Gap — A Cross-Domain Pattern

The most consistent structural finding across all training-relevant domains (Hand Hygiene,
PPE, Injection Safety, Environmental Cleaning) was a universal initial/on-hire training
with a complete absence of annual refresher training and monitoring:

| Training Component | Hand Hygiene | PPE | Injection Safety | Environmental Cleaning |
|-------------------|--------------|-----|------------------|----------------------|
| Training on hire | 100% | 100% | 100% | 0% |
| Annual refresher | 0% | 0% | 0% | 0% |
| Routine auditing | 0% | 0% | 0% | 0% |
| Feedback to HCW | 0% | 0% | 0% | 0% |

### Injection Safety — Policy vs Observed Practice

A striking divergence existed between policy-level compliance (42.9%) and observed
injection practices (mean 8.82/10, 88.2%). The single observed practice universally
absent was disinfection of the vial septum with alcohol prior to injection (0% of centers).
Two centers (18.2%) did not keep controlled substances locked, though this did not reach
statistical significance (p=0.065). All other observed injection practices were met by
all 11 centers.

### Respiratory Hygiene (0.0%) and Device Reprocessing (0.0%)

Both domains showed complete non-compliance. No center had a respiratory secretion
containment policy, provided facemasks or distanced waiting spaces, or educated HCW on
respiratory hygiene. Device reprocessing showed the largest negative deviation from the
midpoint (−5.50, p=0.001): no enzymatic cleaners, no chemical HLD protocols, no
temperature compliance monitoring, no sterility-protecting storage, and no package
integrity inspection.

### Spearman Correlation

The observed injection safety score showed a weak, non-significant correlation with both
the presence of trained IPC personnel (ρ=0.149, p=0.662) and the total IPC score
(ρ=0.149, p=0.662), expected given the near-zero score variance across centers at N=11.

## Selected Figures

**IPC Compliance (%) by Domain**
![Domain Compliance](5_figures/fig01_domain_compliance_overview.png)

**The Training Gap: Initial vs Annual Training Across All Domains**
![Training Gap](5_figures/fig06_training_gap_across_domains.png)

**Total IPC Score by Health Care Center**
![Scores by Center](5_figures/fig05_total_ipc_score_by_center.png)

## Limitations

- **Very small N:** With only 11 centers, statistical tests are descriptive confirmations
of observed patterns rather than inferential analyses; Spearman correlations have
minimal power.
- **Facility-based checklist design:** The checklist assesses structural and policy
compliance, not actual HCW behavior on the ward; the observed practice sections
partially offset this limitation.
- **Cross-sectional design:** No temporal data on trends or improvement trajectories.
- **Single observer:** All checklists were completed by the researcher, which may
introduce observer bias; inter-rater reliability was not formally assessed.
- **Pre-conflict data:** Data were collected in 2022, before the April 2023 armed conflict
that severely disrupted Sudan's health system; current IPC status is likely worse.
- **Two centers excluded:** Two referral centers (Sangaat and one other) were under
maintenance during data collection and could not be assessed.

## Files

| Script | Purpose |
|--------|---------|
| `2_cleaning/cleaning.py` | Reads pre-scored checklist data; recalculates infrastructure domain score to correct maximum (5 items); computes observed practice scores; adds domain deviation scores from 50% midpoint; adds domain percentage columns |
| `3_notebooks/exploratory_analysis.ipynb` | EDA: data quality check, domain score distributions, item-level compliance profiles, training gap visualization, observed vs policy comparison |
| `4_analysis/figures.py` | All 8 figures generated from cleaned data: domain overview, item-level compliance by domain, total scores by center, training gap |
| `4_analysis/full_analysis.sps` | SPSS syntax: variable and value labels, measurement levels, frequency tables, descriptive statistics, binomial tests (all 58 checklist items), sign tests (domain deviation scores), Spearman correlation |

---

**Data analyst:** *Abdulrahman Sirelkhatim | Analysis conducted April 2026*
