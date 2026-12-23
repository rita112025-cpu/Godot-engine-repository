# Platformer

A small 2D platformer made with Godot 4: three levels, coins, enemies you can stomp, and moving platforms.

用 Godot 4 做的 2D 橫向平台跳躍小遊戲，共三關。角色、平台、敵人和金幣都是用程式碼直接畫出的色塊，沒有使用圖片素材。

## 遊戲內容

- **目標**：從起點走到右邊的紅色旗子就過關，沿路可以收集金幣。
- **金幣**：左上角會顯示目前第幾關，以及已收集／全部的金幣數。
- **敵人**：從上方落到敵人身上會把它踩扁並彈起；從側面碰到敵人就失敗。
- **失敗**：碰到敵人或掉進坑裡。失敗後按 R 重玩這一關。
- **過關**：碰到旗子後按 Enter 進入下一關；第 3 關過關後按 Enter 會回到第 1 關。

## 三個關卡

| 關卡 | 場景檔 | 金幣 | 敵人 | 特色 |
|---|---|---|---|---|
| 第 1 關 | `scenes/level_1.tscn` | 8 | 2 | 入門關卡 |
| 第 2 關 | `scenes/level_2.tscn` | 10 | 4 | 關卡較長，平台較窄，敵人走得較快 |
| 第 3 關 | `scenes/level_3.tscn` | 10 | 3 | 有 3 座來回移動的平台 |

## 操作方式

| 動作 | 按鍵 |
|---|---|
| 向左 | A 或 ← |
| 向右 | D 或 → |
| 跳躍 | 空白鍵、W 或 ↑（按住跳得較高，提早放開跳得較低） |
| 重新開始這一關 | R |
| 過關後進入下一關 | Enter（主鍵盤或數字鍵盤） |

## 執行方式

需要 [Godot 4](https://godotengine.org/)（作者使用 Godot 4.8 測試）。

**用編輯器開啟**

1. 開啟 Godot，在專案管理員選「匯入」。
2. 選這個資料夾裡的 `project.godot`。
3. 按 F5 執行。

**用指令執行**（在專案資料夾內）

```
godot --path .
```

要開啟編輯器，在最後加上 `-e`。

## 匯出成 Windows 執行檔

專案已附 `export_presets.cfg`，預設會把遊戲打包成單一檔案 `build/Platformer.exe`（64 位元 Windows），對方不用安裝 Godot。

1. 先安裝與你的 Godot 版本相同的 Windows 匯出範本（編輯器選單：編輯器 → 管理匯出範本）。
2. 在專案資料夾執行：

```
godot --headless --path . --export-release "Windows Desktop"
```

匯出的 .exe 沒有數位簽章，第一次開啟時 Windows 可能會跳出安全警告。`build/` 資料夾已列在 `.gitignore`，不會被加入 repo。

## 專案結構

```
project.godot          專案設定與按鍵對應
export_presets.cfg     Windows 匯出設定
scenes/                關卡與物件場景
  level_base.tscn      各關共用的玩家、終點、文字和音效
  level_1~3.tscn       三個關卡
scripts/               GDScript 程式碼
audio/                 5 個音效（跳躍、金幣、踩敵人、失敗、過關）
```

## 自訂

- **跳躍與移動手感**：`scripts/player.gd` 開頭的常數，例如 `JUMP_VELOCITY`（跳躍力道）、`GRAVITY`（重力）、`STOMP_BOUNCE_VELOCITY`（踩敵人後彈起的高度，數字越負彈越高）。
- **移動平台**：把 `scenes/moving_platform.tscn` 拖進關卡，設定 `travel`（移動距離）和 `period`（來回一趟的秒數）。
- **音效**：用同名的 WAV 檔取代 `audio/` 裡的檔案即可。

## 素材來源

- 畫面：全部由 GDScript 的繪圖函式產生，沒有外部圖片。
- 音效：由程式產生的 WAV 檔，沒有使用外部音效素材。

## 授權

本專案採用 [MIT 授權](LICENSE)。你可以自由使用、修改和分享，只要保留著作權聲明與授權說明。
