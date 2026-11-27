"""Student Performance and Attendance Analytics.
Run: python python/analyze.py
Input: data/student_performance.csv
Outputs: reports/cleaned_student_performance.csv and reports/summary.txt
"""
from pathlib import Path
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
INPUT = ROOT / "data" / "student_performance.csv"
OUT = ROOT / "reports"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(INPUT)
required = ["student_id", "student_name", "department", "semester",
            "attendance_percentage", "subject_1_marks",
            "subject_2_marks", "subject_3_marks"]
missing = [c for c in required if c not in df.columns]
if missing:
    raise ValueError(f"Missing required columns: {missing}")

# Basic data quality checks and cleaning
df = df.drop_duplicates(subset=["student_id"])
numeric = ["attendance_percentage", "subject_1_marks",
           "subject_2_marks", "subject_3_marks"]
for col in numeric:
    df[col] = pd.to_numeric(df[col], errors="coerce")
df = df.dropna(subset=numeric)
df = df[df["attendance_percentage"].between(0, 100)]
for col in numeric[1:]:
    df = df[df[col].between(0, 100)]

df["average_marks"] = df[["subject_1_marks", "subject_2_marks",
                           "subject_3_marks"]].mean(axis=1).round(2)
df["attendance_status"] = df["attendance_percentage"].apply(
    lambda x: "Below 75%" if x < 75 else "Eligible (75%+)"
)
df["result"] = df["average_marks"].apply(
    lambda x: "Pass" if x >= 40 else "Needs Improvement"
)
df["grade"] = pd.cut(
    df["average_marks"],
    bins=[-0.01, 39.99, 49.99, 59.99, 69.99, 79.99, 100],
    labels=["F", "D", "C", "B", "A", "A+"]
)

df.to_csv(OUT / "cleaned_student_performance.csv", index=False)

total = len(df)
pass_rate = (df["result"].eq("Pass").mean() * 100) if total else 0
avg_att = df["attendance_percentage"].mean() if total else 0
avg_marks = df["average_marks"].mean() if total else 0
below = int(df["attendance_percentage"].lt(75).sum())
dept = df.groupby("department", dropna=False).agg(
    students=("student_id", "count"),
    avg_marks=("average_marks", "mean"),
    avg_attendance=("attendance_percentage", "mean"),
    pass_count=("result", lambda s: s.eq("Pass").sum())
).round(2)

lines = [
    "STUDENT PERFORMANCE & ATTENDANCE SUMMARY",
    "=========================================",
    f"Students analysed: {total}",
    f"Average marks: {avg_marks:.2f}",
    f"Average attendance: {avg_att:.2f}%",
    f"Pass rate: {pass_rate:.2f}%",
    f"Students below 75% attendance: {below}",
    "",
    "DEPARTMENT-WISE SUMMARY",
    dept.to_string(),
    "",
    "Note: This is sample/demo data. Replace it with authorised institutional data."
]
(OUT / "summary.txt").write_text("\n".join(lines), encoding="utf-8")
print("\n".join(lines))
