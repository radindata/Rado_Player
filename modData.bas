Attribute VB_Name = "modData"
Option Explicit

Public Sub InitializeDataSheets(ByVal wb As Workbook)
    Dim names As Variant, headers As Variant, i As Long
    names = Array("تنظیمات", "کاربران", "شعب", "پرونده‌ها", "رویدادها")
    headers = Array( _
        Array("کلید", "مقدار"), _
        Array("شناسه", "نام کاربری", "نمک", "هش", "فعال"), _
        Array("شناسه", "نام شعبه", "شاخص", "آدرس", "تلفن", "کد پستی", "مسئول", "معاون", "معاون اعتباری", "رئیس دایره", "معاون اعتبارات", "پیش‌فرض"), _
        Array("شناسه", "عنوان", "وضعیت", "تاریخ ایجاد", "تاریخ تکمیل"), _
        Array("زمان", "کاربر", "عملیات", "شرح"))
    For i = LBound(names) To UBound(names)
        EnsureSheet wb, CStr(names(i)), headers(i)
        wb.Worksheets(CStr(names(i))).Visible = xlSheetVeryHidden
    Next i
End Sub

Private Sub EnsureSheet(ByVal wb As Workbook, ByVal sheetName As String, ByVal cols As Variant)
    Dim ws As Worksheet, j As Long
    On Error Resume Next
    Set ws = wb.Worksheets(sheetName)
    On Error GoTo 0
    If ws Is Nothing Then Set ws = wb.Worksheets.Add(After:=wb.Worksheets(wb.Worksheets.Count)): ws.Name = sheetName
    For j = LBound(cols) To UBound(cols): ws.Cells(1, j + 1).Value = cols(j): Next j
    Set ws = Nothing
End Sub
