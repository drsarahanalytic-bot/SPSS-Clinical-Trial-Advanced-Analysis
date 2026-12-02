* Encoding: UTF-8.

DATASET ACTIVATE DataSet2.
GLM HbA1c_Baseline HbA1c_Month1 HbA1c_Month3 BY Treatment_Group
  /WSFACTOR=Time 3 Polynomial 
  /METHOD=SSTYPE(3)
  /PLOT=PROFILE(Time*Treatment_Group) TYPE=LINE ERRORBAR=NO MEANREFERENCE=NO YAXIS=AUTO
  /PRINT=DESCRIPTIVE ETASQ 
  /CRITERIA=ALPHA(.05)
  /WSDESIGN=Time 
  /DESIGN=Treatment_Group.

KM Followup_Months BY Treatment_Group
  /STATUS=Relapse_Event(1)
  /PRINT TABLE MEAN
  /PLOT SURVIVAL
  /TEST LOGRANK
  /COMPARE OVERALL POOLED.

COXREG Followup_Months
  /STATUS=Relapse_Event(1)
  /CONTRAST (Treatment_Group)=Indicator(1)
  /METHOD=ENTER HbA1c_Baseline Age Treatment_Group 
  /PRINT=CI(95)
  /CRITERIA=PIN(.05) POUT(.10) ITERATE(20).
