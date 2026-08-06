; ==============================================
; 簡単スクショツール (AutoHotkey v2用)
; F9  : 画面全体をスクショ → 自動保存 + クリップボードにコピー
; F10 : 範囲選択スクショ → 選択後、自動でファイル保存
; 保存先: デスクトップ\Screenshots フォルダ
; ==============================================

; このスクリプトが置いてあるフォルダのパスを取得
scriptDir := A_ScriptDir

; F9キー: 全画面スクショ
F9:: {
    RunWait('powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "' . scriptDir . '\fullscreen.ps1"', , "Hide")
    TrayTip("スクショ完了", "画面全体を保存したよ", 1)
}

; F10キー: 範囲選択スクショ(Windows標準の切り取り機能を呼び出す)
F10:: {
    ; Windows標準の「切り取り領域とスケッチ」を起動(Win+Shift+Sと同じ)
    Send("#+s")
    ; 選択が終わってクリップボードに画像が入るのを待ってから保存
    Run('powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File "' . scriptDir . '\save_clip.ps1"', , "Hide")
    TrayTip("範囲選択スクショ", "選択したら自動保存されるよ", 1)
}
