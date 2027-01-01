Attribute VB_Name = "modSecurity"
Option Explicit

' Stage-one placeholder: credential hashing and enrollment are not implemented.
' Never store a password in worksheet cells or source code.
Public Function IsInitialSetupRequired() As Boolean
    IsInitialSetupRequired = (Len(CStr(ThisWorkbook.Worksheets("تنظیمات").Range("B1").Value)) = 0)
End Function
