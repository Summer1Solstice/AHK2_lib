/************************************************************************
 * @description format使用半角空格，按字符个数对齐字符串，但是中文、全角字符占2个半角空格宽，导致对不齐。
 * Align函数优先使用全角空格填充，再使用半角空格补齐。
 * 在视觉上大致左对齐，如果使用等宽字体，对齐效果会更好。
 * @author 
 * @date 2026/11/26
 * @version 0.0.0
 ***********************************************************************/

#Requires AutoHotkey v2.0
#Include Repeat.ahk

/**
 * 在视觉上左（大概）对齐字符串
 * @param str 字符串
 * @param width 宽度
 */
Align(str, width) {
    width *= 2
    for i in StrSplit(str) {
        if i ~= "[\p{Han}！-～]" {
            width -= 2
        } else {
            width -= 1
        }
    }
    str .= "　".Repeat(width // 2)
    if width & 1 {
        str .= " "
    }
    return str
}
;@Ahk2Exe-IgnoreBegin
if A_LineFile = A_ScriptFullPath {
    for i in ["测试", "test", "测试test", "测试---"] {
        OutputDebug Align(i, 10) "|`n"
    }
    for i in ["测试", "test", "测试test", "测试---"] {
        OutputDebug Format("{1:-10}|`n", i)
    }
}
;@Ahk2Exe-IgnoreEnd
