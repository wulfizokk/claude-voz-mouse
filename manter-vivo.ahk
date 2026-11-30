#Requires AutoHotkey v2.0
#NoTrayIcon
#SingleInstance Off

; Vigia: se o voz-mouse.ahk não estiver rodando, sobe ele de novo e sai.
; Feito para o Agendador de Tarefas chamar a cada poucos minutos.

alvo := A_ScriptDir "\voz-mouse.ahk"

DetectHiddenWindows true
SetTitleMatchMode 2
if !WinExist(alvo " ahk_class AutoHotkey")
    Run '"' A_AhkPath '" "' alvo '"'
ExitApp
