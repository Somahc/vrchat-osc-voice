#Requires AutoHotkey v2.0

; AutoHotkey v2.0 常駐版：ホットキーで Node スクリプトを毎回起動
#SingleInstance Force
#Warn
SetWorkingDir A_ScriptDir

; ==== 設定 ====
NodePath   := "C:\Program Files\Volta\node.exe"
ScriptPath := "D:\dev\vrchat-osc-voice\toggle-voice.cjs"  ; 既存のトグル用スクリプト

; 実行関数（毎回新しいプロセスで起動／ウィンドウは非表示）
RunToggle() {
    global NodePath, ScriptPath
    ; cmd /c 経由で実行後すぐ終了（安定性向上）
    Cmd := Format('{} /c ""{}" "{}""', A_ComSpec, NodePath, ScriptPath)
    Run(Cmd, , "Hide")
}

; ==== ホットキー割り当て ====
; PowerToys で任意キー → F24 に変換して使う
F24::RunToggle()

; 右クリック→Exit で終了できるようにしておく
#HotIf WinActive("ahk_class AutoHotkey")  ; AHK 自体のウィンドウが前面のとき
Esc::ExitApp
#HotIf
