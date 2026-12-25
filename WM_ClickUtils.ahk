/************************************************************************
 * @description WIP
 * @learn https://learn.microsoft.com/en-us/windows/win32/inputdev/mouse-input-notifications
 * @author 
 * @date 2026/12/03
 * @version 0.0.0
 ***********************************************************************/

#Requires AutoHotkey v2.0

WM_MOUSEFIRST := 0x200   ; 鼠标消息区间起始标记，非真实消息，仅用于判断消息范围
WM_MOUSEMOVE := 0x200   ; 鼠标在窗口客户区移动
WM_LBUTTONDOWN := 0x201   ; 左键按下
WM_LBUTTONUP := 0x202   ; 左键抬起
WM_LBUTTONDBLCLK := 0x203   ; 左键双击（窗口需 CS_DBLCLKS）
WM_RBUTTONDOWN := 0x204   ; 右键按下
WM_RBUTTONUP := 0x205   ; 右键抬起
WM_RBUTTONDBLCLK := 0x206   ; 右键双击（窗口需 CS_DBLCLKS）
WM_MBUTTONDOWN := 0x207   ; 中键按下
WM_MBUTTONUP := 0x208   ; 中键抬起
WM_MBUTTONDBLCLK := 0x209   ; 中键双击（窗口需 CS_DBLCLKS）
WM_MOUSEWHEEL := 0x20A   ; 垂直滚轮滚动
WM_XBUTTONDOWN := 0x20B   ; XButton（侧键）按下
WM_XBUTTONUP := 0x20C   ; XButton（侧键）抬起
WM_XBUTTONDBLCLK := 0x20D   ; XButton（侧键）双击（窗口需 CS_DBLCLKS）
WM_MOUSEHWHEEL := 0x20E   ; 水平滚轮滚动
WM_MOUSELAST := 0x20E   ; 鼠标消息区间结束标记，和 WM_MOUSEHWHEEL 同值

class WM_ClickUtils {
    lParam := {
        coord: (x, y) => (y << 16 | x)
    }
    test() {
        target := "ahk_exe chrome.exe"
        wParam := 0
        ; 600,20
        lParam := 20 << 16 | 600
        PostMessage(WM_LBUTTONDOWN, wParam, lParam, , target)
        PostMessage(WM_LBUTTONUP, wParam, lParam, , target)
    }
}
;@Ahk2Exe-IgnoreBegin
if A_LineFile = A_ScriptFullPath {
    WM_ClickUtils().test()
}
;@Ahk2Exe-IgnoreEnd
