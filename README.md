## Name                Reg No

Jerry Wendo      -   C026-01-2709/2025

Weddy Kanana     -   C026-01-2669/2025

Stacy Njeri      -   C026-01-0939/2025

Schyler Chartley   - C026-01-0979/2025

Bruce Kariti   -     C026-01-0969/2025

## THE PROBLEM

Unlike big hospitals in towns, vilage dispensaries do not have triage systems, digital records, or enough staff to sort patients according to the urgency of their condition.As a result, patients are attended to on a first-come, first-served basis. This means that a patient with a minor headache may be treated before a child with severe malaria or a mother with high fever. Such delays have led to complications, unnecessary deaths, and increased pressure on the already overworked health worker.With the knowledge of Knowledge-Based Systems, it is now
possible to capture the knowledge of an experienced nurse and store it in a computer system. The system can then reason like a nurse and help to sort patients quickly and correctly.

The village dispensary has no proper system for prioritizing patients. Patients queue for long hours, sometimes 4 to 5 hours, without knowing when they will be seen. There is no standard way to decide who should be seen first, and the decision depends entirely on the nurse's memory and experience. Due to the same, this has caused:

1. Long Waiting Time
   
2. Risk of Death for children under five and elderly
   
3. Nurse Burnout
   
4. Loss of Knowledge when nurse is transferred

5. Inconsistent Decisions

6. No proper record keeping

## SOLUTION

Predicate-Calculus Rules

### Rule 1: Children with fever need attention

∀x [(patient(x) ∧ child(x) ∧ has_symptom(x, fever)) -> high_priority(x)]

A patient who is a child and has a fever is classified as high priority.

### Rule 2: Pregnant mothers with high fever need attention

∀x [(patient(x) ∧ pregnant(x) ∧ has_symptom(x, high_fever)) -> high_priority(x)]

A pregnant patient with a high fever is classified as high priority.

### Rule 3: Elderly patients with breathing problems need attention

∀x [(patient(x) ∧ elderly(x) ∧ has_symptom(x, difficulty_breathing)) -> high_priority(x)]

An elderly patient with difficulty breathing is classified as high priority.

### Rule 4: Patients with breathing difficulties are emergencies

∀x [(patient(x) ∧ has_symptom(x, difficulty_breathing)) -> emergency(x)]

A patient with difficulty breathing is classified as an emergency.

### Rule 5: Patients with minor headaches

∀x [(patient(x) ∧ has_condition(x, headache)) -> low_priority(x)]

A patient whose recorded condition is headache is classified as low priority, as specified in the supplied rules.

### Rule 6: High-priority patients need attention

∀x [high_priority(x) -> needs_attention(x)]

Every high-priority patient is identified as needing attention.

### Rule 6 (continued): Emergency patients need attention

∀x [emergency(x) -> needs_attention(x)]

Every emergency patient is identified as needing attention

Applying the Rules to the Patients

#### 1.	John
   
John is a patient, is a child and has a fever. These facts satisfy Rule 1.
Derived conclusion: high_priority(john) and needs_attention(john).

#### 2.	Mary

Mary is a patient and has headache recorded as her medical condition. This satisfies Rule 5.
Derived conclusion: low_priority(Mary).

#### 3.	Peter
   
Peter is a patient, is elderly and has difficulty breathing. This satisfies Rule 3. His breathing difficulty also satisfies Rule 4.
Derived conclusion: high_priority(peter), emergency(peter) and needs_attention(peter).

#### 4.	Ann
   
Ann is a patient, is pregnant and has a high fever. These facts satisfy Rule 2.
Derived conclusion: high_priority(Ann) and needs_attention(Ann).

#### 5.	James
   
James is an adult patient with cough and flu recorded. None of the supplied rules matches these facts.
Derived conclusion: No priority classification is derived by the current rules.



