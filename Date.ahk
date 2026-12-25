/************************************************************************
 * @description `FmtTUT`工具类，对内置函数`FormatTime`的包装。
 * `Date`、`Time`、`DateTime`、`TimeStamp`，提供日期、时间、日期时间、时间戳相关的派生类。
 * @author Summer1Solstice
 * @date 2026/06/26
 * @version 0.1.1
 ***********************************************************************/

#Requires AutoHotkey v2.0
;@region FmtTUT
; FmtTUT，全称FormatTimeUtils
class FmtTUT {
    /**
     * 检查参数是否为有效的时间字符串
     */
    static CheckParams(arg) {
        static NOT_TIME_STRING := "{1}`t不是有效的YYYYMMDDHH24MISS格式数字字符串"
        static TYPE_ERR_MSG := "参数的期望类型为原始值(String|Number)，实际类型为 {1}"
        if ( not arg is Primitive) {
            throw Format(TYPE_ERR_MSG, Type(arg))
        }
        if (StrLen(arg) != 14) or ( not IsTime(arg)) {
            throw Format(NOT_TIME_STRING, arg)
        }
        return true
    }
    /**
     * 转换为长日期格式
     * 1970年1月1日
     * @param Date 
     * @returns {String} 
     */
    static LongDate(Date) => this.CheckParams(Date) ? FormatTime(Date, "LongDate") : ""
    /**
     * 转换为时间格式
     * 0:00:00
     * @param Time 
     * @returns {String} 
     */
    static TimeT0(Time) => this.CheckParams(Time) ? FormatTime(Time " T0", "Time") : ""
    /**
     * 转换为日期时间格式
     * 1970年1月1日 0:00:00
     * @param DateTime 
     * @returns {String} 
     */
    static DateTimeT0R(DateTime) => this.CheckParams(DateTime) ? FormatTime(DateTime " T0 R") : ""
    /**
     * 转换为RFC1123格式
     * Thu, 1 Jan 1970 00:00:00 GMT
     * @param DateTime 
     * @returns {String} 
     */
    static RFC1123(DateTime) => this.CheckParams(DateTime) ? FormatTime(DateTime " L0x0409", "ddd, d MMM yyyy HH:mm:ss 'GMT'") : ""
    ; UTC历元
    static Epoch := "19700101000000"
    /**
     * 转换为时间戳
     * @param DateTime 
     * @returns {Integer} 
     */
    static TimeStamp(DateTime) => this.CheckParams(DateTime) ? DateDiff(DateTime, this.Epoch, "Seconds") : ""
    ; 时区偏移量(Seconds)
    static TimeZoneOffset := 28800
    ; 获取时区信息
    static GetTimeZoneInfo() {
        TZI := Buffer(172, 0)
        DllCall("GetTimeZoneInformation", "Ptr", TZI)
        return FmtTUT.TimeZoneOffset := Abs(NumGet(TZI, "Short") * 60)
    }
}
;@region Date
; 日期
class Date {
    /**
     * 分解日期，可选返回[年,月,日]的数组类型。
     * @param {String} Date 日期字符串，格式为YYYYMMDDHH24MISS
     * @param {Integer} List 是否返回数组类型，默认false
     * @returns {Array | Object} Object: Year: 年，Month: 月，Day: 日；Array: 年、月、日，按顺序排列。
     */
    static Split(Date := A_Now, List := false) {
        if List {
            return [
                FormatTime(Date, "yyyy"),
                FormatTime(Date, "MM"),
                FormatTime(Date, "dd"),
            ]
        }
        return {
            Year: FormatTime(Date, "yyyy"),
            Month: FormatTime(Date, "MM"),
            Day: FormatTime(Date, "dd"),
        }
    }
    ; 本地日期
    static Local => FmtTUT.LongDate(A_Now)
    ; UTC日期
    static UTC => FmtTUT.LongDate(A_NowUTC)
    /**
     * 日期格式化 1970年1月1日
     * @param Date 
     * @returns {String | void} 
     */
    static Call(Date) => FmtTUT.LongDate(Date)
}
;@region Time
; 时间
class Time {
    /**
     * 分解时间，可选返回[时,分,秒]的数组类型。
     * @param {String} Date 时间字符串，格式为YYYYMMDDHH24MISS
     * @param {Integer} List 是否返回数组类型，默认false
     * @returns {Array | Object} Object: Hour: 小时，Min: 分钟，Sec: 秒；Array: 小时、分、秒，按顺序排列。
     */
    static Split(Date := A_Now, List := false) {
        if List {
            return [
                FormatTime(Date, "HH"),
                FormatTime(Date, "mm"),
                FormatTime(Date, "ss"),
            ]
        }
        return {
            Hour: FormatTime(Date, "HH"),
            Min: FormatTime(Date, "mm"),
            Sec: FormatTime(Date, "ss"),
        }
    }
    ; 本地时间
    static Local => FmtTUT.TimeT0(A_Now)
    ; UTC时间
    static UTC => FmtTUT.TimeT0(A_NowUTC)
    /**
     * 格式化 0:00:00
     * @param Time 
     * @returns {String | void} 
     */
    static Call(Time) => FmtTUT.TimeT0(Time)
}
;@region DateTime
; 日期时间
class DateTime {
    /**
     * 分解日期时间，可选返回[年,月,日,时,分,秒]的数组类型。
     * @param {String} Date 日期时间字符串，格式为YYYYMMDDHH24MISS
     * @param {Integer} List 是否返回数组类型，默认false
     * @returns {Array | Object} Object: Year: 年，Month: 月，Day: 日，Hour: 小时，Min: 分钟，Sec: 秒；Array: 年、月、日、时、分、秒，按顺序排列。
     */
    static Split(Date := A_Now, List := false) {
        if List {
            return [
                FormatTime(Date, "yyyy"),
                FormatTime(Date, "MM"),
                FormatTime(Date, "dd"),
                FormatTime(Date, "HH"),
                FormatTime(Date, "mm"),
                FormatTime(Date, "ss"),
            ]
        }
        return {
            Year: FormatTime(Date, "yyyy"),
            Month: FormatTime(Date, "MM"),
            Day: FormatTime(Date, "dd"),
            Hour: FormatTime(Date, "HH"),
            Min: FormatTime(Date, "mm"),
            Sec: FormatTime(Date, "ss"),
        }
    }
    ; 本地日期时间
    static Local => FmtTUT.DateTimeT0R(A_Now)
    ; UTC日期时间
    static UTC => FmtTUT.DateTimeT0R(A_NowUTC)
    ; RFC1123日期时间
    static RFC1123 => FmtTUT.RFC1123(A_NowUTC)
    /**
     * 格式化 1970年1月1日 0:00:00
     * @param DateTime 
     * @returns {String | void} 
     */
    static Call(DateTime) => FmtTUT.DateTimeT0R(DateTime)
}
;@region TimeStamp
; 时间戳
class TimeStamp {
    ; UTC时间戳(Seconds)
    static UTC => FmtTUT.TimeStamp(A_NowUTC)
    ; UTC毫秒时间戳(millisecond)
    static ms => FmtTUT.TimeStamp(A_NowUTC) . A_MSec
    /**
     * 时间戳转YYYYMMDDHH24MISS格式
     * @param TimeStamp 时间戳
     * @returns {String} 日期时间字符串
     */
    static toDateTime(TimeStamp) => DateAdd(FmtTUT.Epoch, SubStr(TimeStamp, 1, 10), "Seconds")
    /**
     * 转换为时间戳
     * @param DateTime 
     * @returns {Integer} 
     */
    static Call(DateTime) => FmtTUT.TimeStamp(DateTime)
}

;@Ahk2Exe-IgnoreBegin
if A_LineFile = A_ScriptFullPath {
    for C in [FmtTUT, Date, Time, DateTime, TimeStamp] {
        OutputDebug("=====" C.Prototype.__Class "=====`n")
        for P in C.OwnProps() {
            if P ~= "__|Prototype" {
                continue
            }
            if C.%P% is Primitive {
                OutputDebug(p "=" C.%P% "`n")
            } else {
                if C.%P%.MinParams > 1 {
                    continue
                }
                try OutputDebug(p "=" C.%P%() "`n")
            }
        }
    }
}
;@Ahk2Exe-IgnoreEnd
