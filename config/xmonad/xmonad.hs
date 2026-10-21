import XMonad
import qualified XMonad.StackSet as W
import qualified Data.Map.Strict as M
import Graphics.X11.ExtraTypes.XF86
import XMonad.Hooks.EwmhDesktops (ewmh, ewmhFullscreen)
import XMonad.Layout.NoBorders (noBorders)
import XMonad.Layout.Spacing (spacing)
import XMonad.Util.SpawnOnce (spawnOnce)
import System.Exit (exitSuccess)

main :: IO ()
main = xmonad . ewmhFullscreen . ewmh $ def
  { terminal = "ghostty"
  , modMask = mod4Mask
  , workspaces = map show [1 :: Int .. 9]
  , borderWidth = 2
  , normalBorderColor = "#371810"
  , focusedBorderColor = "#e5b9c6"
  , layoutHook = spacing 9 (Tall 1 (3/100) (1/2) ||| Mirror (Tall 1 (3/100) (1/2)) ||| noBorders Full)
  , startupHook = do
      spawnOnce "picom --config $HOME/.config/picom/picom.conf"
      spawnOnce "feh --bg-fill $HOME/Wallpaper/catppuccin.png"
      spawnOnce "dunst"
  , keys = myKeys
  }

myKeys conf = M.fromList $ bindings ++ workspaceKeys
 where
  modKey = modMask conf
  bindings =
    [ ((modKey, xK_Return), spawn "ghostty")
    , ((modKey, xK_r), spawn "$HOME/.config/rofi/scripts/launcher")
    , ((modKey, xK_p), spawn "$HOME/.config/rofi/scripts/power")
    , ((modKey, xK_t), spawn "$HOME/.config/rofi/scripts/theme_switcher")
    , ((modKey, xK_s), spawn "flameshot gui")
    , ((modKey, xK_j), windows W.focusDown)
    , ((modKey, xK_k), windows W.focusUp)
    , ((modKey, xK_space), windows W.focusDown)
    , ((modKey .|. shiftMask, xK_j), windows W.swapDown)
    , ((modKey .|. shiftMask, xK_k), windows W.swapUp)
    , ((modKey, xK_h), sendMessage Shrink)
    , ((modKey, xK_l), sendMessage Expand)
    , ((modKey, xK_Tab), sendMessage NextLayout)
    , ((modKey, xK_c), kill)
    , ((modKey .|. controlMask, xK_r), restart "xmonad" True)
    , ((modKey .|. controlMask, xK_q), io exitSuccess)
    , ((0, xF86XK_AudioRaiseVolume), spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")
    , ((0, xF86XK_AudioLowerVolume), spawn "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
    , ((0, xF86XK_AudioMute), spawn "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
    , ((0, xF86XK_AudioPlay), spawn "playerctl play-pause")
    , ((0, xF86XK_AudioPrev), spawn "playerctl previous")
    , ((0, xF86XK_AudioNext), spawn "playerctl next")
    , ((0, xF86XK_MonBrightnessUp), spawn "brightnessctl set 10%+")
    , ((0, xF86XK_MonBrightnessDown), spawn "brightnessctl set 10%-")
    ]
  workspaceKeys =
    [ ((modKey, key), windows $ W.greedyView workspace)
    | (workspace, key) <- zip (workspaces conf) [xK_1 .. xK_9]
    ] ++
    [ ((modKey .|. shiftMask, key), windows $ W.shift workspace)
    | (workspace, key) <- zip (workspaces conf) [xK_1 .. xK_9]
    ]
