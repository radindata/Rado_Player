Attribute VB_Name = "modNavigation"
Option Explicit

Public Sub ShowSection()
    Dim sectionName As String
    sectionName = CStr(Application.Caller)
    MsgBox "این بخش در مراحل بعدی توسعه می‌یابد.", vbInformation, sectionName
End Sub
