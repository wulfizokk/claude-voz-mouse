#Requires AutoHotkey v2.0
#SingleInstance Force

; Botão lateral do G502 HERO = segurar Espaço (push-to-talk do voice do Claude Code).
;
; O Claude Code detecta "tecla segurada" pela repetição automática da tecla, e uma
; tecla injetada uma vez só não repete. Por isso o botão reenvia Espaço em laço
; enquanto estiver fisicamente pressionado, e para quando solta.
;
; Vale só nas janelas listadas em JANELAS; fora delas o botão continua "voltar".

BOTAO := "XButton1"        ; lateral traseiro (o mais perto da logo). Dianteiro = XButton2
INTERVALO_MS := 30         ; ritmo parecido com a repetição de um teclado
JANELAS := ["ahk_exe Code.exe", "ahk_exe WindowsTerminal.exe"]

for janela in JANELAS
    GroupAdd "VozClaude", janela

HotIfWinActive "ahk_group VozClaude"
Hotkey BOTAO, Falar
HotIfWinActive

Falar(*) {
    while GetKeyState(BOTAO, "P") {
        SendEvent "{Space}"
        Sleep INTERVALO_MS
    }
}
