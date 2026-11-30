' Lance un script PowerShell sans aucune fenetre visible (pwsh -WindowStyle Hidden affiche quand meme un flash).
' Usage : wscript.exe run-hidden.vbs "C:\chemin\script.ps1" [arguments...]
' Utilise par le Planificateur de taches Windows (ex. tache "Veilles hebdo (Claude)").

Option Explicit
Dim shell, cmd, i

If WScript.Arguments.Count = 0 Then WScript.Quit 1

cmd = "pwsh.exe -NoProfile -ExecutionPolicy Bypass -File """ & WScript.Arguments(0) & """"
For i = 1 To WScript.Arguments.Count - 1
    cmd = cmd & " """ & WScript.Arguments(i) & """"
Next

Set shell = CreateObject("WScript.Shell")
' 0 = fenetre cachee, True = attendre la fin pour renvoyer le code de sortie au Planificateur.
WScript.Quit shell.Run(cmd, 0, True)
