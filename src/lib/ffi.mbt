// JavaScript FFI 接口定义

// 外部类型定义 - 会被编译为 externref
#external
type JSValue

// Canvas 相关 FFI 函数
fn get_canvas_context() -> JSValue = "host" "get_canvas_context"
fn clear_canvas(ctx : JSValue, width : Int, height : Int) -> Unit = "host" "clear_canvas"
fn fill_rect(ctx : JSValue, x : Int, y : Int, width : Int, height : Int, color : JSValue) -> Unit = "host" "fill_rect"
fn stroke_rect(ctx : JSValue, x : Int, y : Int, width : Int, height : Int, color : JSValue) -> Unit = "host" "stroke_rect"
fn fill_circle(ctx : JSValue, x : Int, y : Int, radius : Int, color : JSValue) -> Unit = "host" "fill_circle"
fn fill_text(ctx : JSValue, text : JSValue, x : Int, y : Int, color : JSValue, font : JSValue) -> Unit = "host" "fill_text"
fn set_font(ctx : JSValue, font : JSValue) -> Unit = "host" "set_font"

// 输入相关 FFI 函数
fn add_key_listener(callback : (JSValue) -> Unit) -> Unit = "host" "add_key_listener"
fn remove_key_listener() -> Unit = "host" "remove_key_listener"

// 存储相关 FFI 函数
fn save_to_storage(key : JSValue, value : JSValue) -> Unit = "host" "save_to_storage"
fn load_from_storage(key : JSValue) -> JSValue = "host" "load_from_storage"

// 时间相关 FFI 函数
fn get_current_time() -> Int = "host" "get_current_time"
fn set_interval(callback : () -> Unit, interval : Int) -> Unit = "host" "set_interval"
fn clear_interval(id : Int) -> Unit = "host" "clear_interval"

// 字符串转换函数 - 在JavaScript端处理
pub fn string_to_js(s : String) -> JSValue = "host" "string_to_js"

pub fn js_to_string(js : JSValue) -> String = "host" "js_to_string"

// 音效相关 FFI 函数
fn play_sound(sound_name : JSValue) -> Unit = "host" "play_sound"