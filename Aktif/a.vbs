Set WshShell = CreateObject("WScript.Shell")

' SPOOF.bat dosyasını gizli modda çalıştır ve işlem bitene kadar bekle
WshShell.Run "deneme.exe", 0, True
WScript.Sleep 2000
WshShell.Run "spoof.bat", 0, True
WshShell.Run "mac.exe", 0, True
WshShell.Run "disk.vbs", 0, True
WshShell.Run "reg.vbs", 0, True

' Rastgele string oluşturma fonksiyonu
Function RandomString(length)
    Dim chars, str, i
    chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    str = ""
    For i = 1 To length
        str = str & Mid(chars, Int((Len(chars) * Rnd) + 1), 1)
    Next
    RandomString = str
End Function

' Rastgele XXXXX-XXXXX formatında değerler oluştur
Randomize
Dim csName, primaryOwnerName
csName = RandomString(5) & "-" & RandomString(5)
primaryOwnerName = RandomString(5) & "-" & RandomString(5)

' Kayıt defteri değerlerini değiştir
Set objShell = CreateObject("WScript.Shell")

' ComputerName değeri
objShell.RegWrite "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ComputerName\ComputerName", csName, "REG_SZ"
objShell.RegWrite "HKLM\SYSTEM\CurrentControlSet\Control\ComputerName\ActiveComputerName\ComputerName", csName, "REG_SZ"
objShell.RegWrite "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Hostname", csName, "REG_SZ"
objShell.RegWrite "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\NV Hostname", csName, "REG_SZ"

' RegisteredOwner değeri
objShell.RegWrite "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\RegisteredOwner", primaryOwnerName, "REG_SZ"

' Bat dosyası tamamlandığında bilgi mesajı göster
MsgBox "Restarting in a minute..", vbInformation + vbOKOnly, "Kawndev"

' Mesaj kutusu kapatıldıktan sonra bilgisayarı yeniden başlat
objShell.Run "shutdown /r /t 5", 0, False

Set WshShell = Nothing
