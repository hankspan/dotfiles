local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- --- 核心引擎設定 ---
-- Windows 下建議強制使用 DirectX，效能最穩
config.front_end = "WebGpu" 

-- --- 外觀 (這部分最像 Setting 功能) ---
-- 配色推薦：如果你喜歡深色，這款對眼睛壓力最小
config.color_scheme = 'Tokyo Night'
-- 字體：如果你剛才裝好了，這裡就會生效
config.font = wezterm.font('JetBrainsMono Nerd Font')
config.font_size = 12.0

-- 視窗裝飾：拿掉 Windows 傳統醜醜的標題列
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.95

-- --- 功能性設定 ---
-- config.default_prog = { 'powershell.exe' } -- 預設開啟 PowerShell
-- 將原本的 powershell.exe 改成 pwsh.exe
config.default_prog = { 'pwsh.exe', '-NoLogo' }

config.scrollback_lines = 10000 -- 留更長的歷史紀錄，方便看 AI 生成的長 Code

-- --- 快捷鍵 (讓你不用滑鼠) ---
config.keys = {
  -- 1. 垂直分屏 (像 iTerm2 的 Cmd+D，Windows 改用 Ctrl+D)
  { 
    key = 'd', 
    mods = 'CTRL', 
    action = wezterm.action.SplitHorizontal { domain = 'CurrentPaneDomain' } 
  },
  -- 2. 水平分屏
  { 
    key = 'e', 
    mods = 'CTRL', 
    action = wezterm.action.SplitVertical { domain = 'CurrentPaneDomain' } 
  },
  -- 3. 關閉分屏 (像關分頁一樣)
  { 
    key = 'x', 
    mods = 'CTRL', 
    action = wezterm.action.CloseCurrentPane { confirm = true } 
  },
  -- 4. 使用 Alt + 方向鍵切換分屏 (這對開發 AI CLI 很方便)
  { key = 'LeftArrow',  mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Left' },
  { key = 'RightArrow', mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Right' },
  { key = 'UpArrow',    mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Up' },
  { key = 'DownArrow',  mods = 'ALT', action = wezterm.action.ActivatePaneDirection 'Down' },

  -- 5. 調整分屏大小 (Ctrl + Shift + 方向鍵)
  { key = 'LeftArrow',  mods = 'CTRL|SHIFT', action = wezterm.action.AdjustPaneSize { 'Left', 5 } },
  { key = 'RightArrow', mods = 'CTRL|SHIFT', action = wezterm.action.AdjustPaneSize { 'Right', 5 } },
  { key = 'UpArrow',    mods = 'CTRL|SHIFT', action = wezterm.action.AdjustPaneSize { 'Up', 5 } },
  { key = 'DownArrow',  mods = 'CTRL|SHIFT', action = wezterm.action.AdjustPaneSize { 'Down', 5 } },
}

return config