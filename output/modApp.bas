Attribute VB_Name = "modApp"
Option Explicit

Public Sub ShowLogin()
    ThisWorkbook.Worksheets("ورود").Activate
End Sub

Public Sub LoginAction()
    MsgBox "راه‌اندازی ورود در مرحله بعد تکمیل می‌شود.", vbInformation, "میز تسهیلات"
End Sub

Public Sub TogglePassword()
    With ThisWorkbook.Worksheets("ورود").Shapes("PasswordField").TextFrame2.TextRange.Font
        If .Fill.Visible Then
            .Fill.Visible = msoFalse
        Else
            .Fill.Visible = msoTrue
        End If
    End With
End Sub

Public Sub OpenDashboard()
    ThisWorkbook.Worksheets("داشبورد").Activate
End Sub
