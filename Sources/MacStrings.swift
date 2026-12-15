// Forja: the texts that only the Mac version has (the standard menu commands).
// Copyright (C) 2026 Gabriel Castiglia. Licensed under the GNU GPL, version 2 only.
// Date: November 10, 2026
// SPDX-License-Identifier: GPL-2.0-only
//
// The menu bar follows the app's language, not the Mac's, so the standard commands are
// written here in the three languages, with the words macOS itself uses.

enum X: Int, CaseIterable {
    case menuAboutApp, menuHide, menuHideOthers, menuShowAll, menuQuit
    case menuClose, menuEdit, menuCut, menuCopy, menuPaste, menuSelectAll
    case menuWindow, menuMinimize, menuZoom
    case copyOne
    case tipClearTime, clearSeconds, clearMinutes, menuUpdate, menuUpdateAuto
    case errTootight, stTriesFail, firstUpdHead, firstUpdBody, firstUpdYes, firstUpdNo
}

let MAC_STRINGS: [[String]] = [
    ["About Forja", "Forja について", "Acerca de Forja"],
    ["Hide Forja", "Forja を非表示", "Ocultar Forja"],
    ["Hide Others", "ほかを非表示", "Ocultar otros"],
    ["Show All", "すべてを表示", "Mostrar todo"],
    ["Quit Forja", "Forja を終了", "Salir de Forja"],
    ["Close", "閉じる", "Cerrar"],
    ["Edit", "編集", "Edición"],
    ["Cut", "カット", "Cortar"],
    ["Copy", "コピー", "Copiar"],
    ["Paste", "ペースト", "Pegar"],
    ["Select All", "すべてを選択", "Seleccionar todo"],
    ["Window", "ウインドウ", "Ventana"],
    ["Minimize", "しまう", "Minimizar"],
    ["Zoom", "拡大/縮小", "Zoom"],
    ["Copy this password", "このパスワードをコピー", "Copiar esta contraseña"],
    ["How long a copied password stays on the clipboard. Choosing a time also switches clearing on.", "コピーしたパスワードをクリップボードに残す時間。時間を選ぶと自動消去もオンになります。", "Cuánto tiempo queda en el portapapeles una contraseña copiada. Elegir un tiempo también enciende el borrado."],
    ["%d s", "%d秒後", "%d s"],
    ["%d min", "%d分後", "%d min"],
    ["Check for Updates…", "アップデートを確認…", "Buscar actualizaciones…"],
    ["Check for Updates Daily", "毎日自動でアップデートを確認", "Buscar actualizaciones todos los días"],
    ["These rules leave so few passwords that making one would take too long. Relax one of them.", "規則が厳しすぎて、パスワードを作るのに時間がかかりすぎます。どれかを緩めてください。", "Estas reglas dejan tan pocas contraseñas que generar una tardaría demasiado. Flexibiliza alguna."],
    ["No password following these rules came up after many tries. Relax one of them.", "何度試しても、規則を満たすパスワードが出ませんでした。どれかを緩めてください。", "Después de muchos intentos no salió ninguna contraseña que cumpla estas reglas. Flexibiliza alguna."],
    ["Check for new versions automatically?", "新しいバージョンを自動で確認しますか？", "¿Buscar versiones nuevas automáticamente?"],
    ["Forja can ask GitHub once a day whether there is a newer version, and offer it when there is. Only the latest version is asked for: nothing about your passwords or your settings is sent. You can change this at any time in Help → Check for Updates Daily.", "Forja は 1 日に 1 回、新しいバージョンがあるかを GitHub に問い合わせ、あればお知らせします。問い合わせるのは最新のバージョンだけで、パスワードや設定は一切送信されません。この設定は［ヘルプ］→［毎日自動でアップデートを確認］でいつでも変更できます。", "Forja puede preguntarle a GitHub una vez por día si hay una versión más nueva y ofrecértela cuando la haya. Solo se pregunta cuál es la última versión: no se envía nada de tus contraseñas ni de tu configuración. Lo puedes cambiar cuando quieras en Ayuda → Buscar actualizaciones todos los días."],
    ["Check Daily", "毎日確認する", "Buscar todos los días"],
    ["Don't Check", "確認しない", "No buscar"],
]

extension AppModel {
    func extra(_ x: X) -> String { MAC_STRINGS[x.rawValue][lang.rawValue] }
}
