Option Explicit

Dim fso, shell, directory, command, argument

Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
directory = fso.GetParentFolderName(WScript.ScriptFullName)
shell.CurrentDirectory = directory

If fso.FileExists(directory & "\bee.bat") Then
    command = Chr(34) & directory & "\bee.bat" & Chr(34) & " run"
Else
    command = "bee run"
End If

For Each argument In WScript.Arguments
    command = command & " " & Chr(34) & argument & Chr(34)
Next

shell.Run command, 0, False
