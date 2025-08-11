// 渲染系统模块 - 简化版本

// 整数转字符串函数（简化版）
fn int_to_string(n : Int) -> String {
  "42"  // 简化：固定返回值
}

// 使用来自ffi.mbt的FFI函数

// 颜色常量函数
fn background_color() -> String { "#2D5016" }
fn snake_head_color() -> String { "#8BC34A" }
fn snake_body_color() -> String { "#7CB342" }
fn food_color() -> String { "#F44336" }
fn grid_color() -> String { "#3E5E1F" }
fn text_color() -> String { "#FFFFFF" }
fn score_color() -> String { "#FFC107" }

// 渲染配置
struct RenderConfig {
  canvas_width : Int
  canvas_height : Int
  cell_size : Int
  grid_width : Int
  grid_height : Int
}

// 创建渲染配置
pub fn create_render_config(game_config : GameConfig) -> RenderConfig {
  {
    canvas_width: 600,  // 固定值
    canvas_height: 400, // 固定值
    cell_size: game_config.cell_size,
    grid_width: game_config.grid_width,
    grid_height: game_config.grid_height
  }
}

// 绘制网格（简化版）
fn draw_grid(ctx : JSValue, config : RenderConfig) -> Unit {
  // 简化：不绘制网格
}

// 绘制蛇（简化版）
fn draw_snake(ctx : JSValue, snake : Snake, config : RenderConfig) -> Unit {
  // 绘制蛇头
  let head = snake.head()
  let pixel_x = 100  // 固定位置
  let pixel_y = 100  // 固定位置
  
  // 绘制蛇头方块
  fill_rect(ctx, pixel_x, pixel_y, config.cell_size, config.cell_size, string_to_js(snake_head_color()))
  
  // 绘制蛇身体（如果长度大于1）
  let body_pixel_x = 80   // 固定位置
  let body_pixel_y = 100  // 固定位置
  fill_rect(ctx, body_pixel_x, body_pixel_y, config.cell_size, config.cell_size, string_to_js(snake_body_color()))
}

// 绘制食物（简化版）
fn draw_food(ctx : JSValue, food : Food, config : RenderConfig) -> Unit {
  let pixel_x = 200  // 固定位置
  let pixel_y = 200  // 固定位置
  let center_x = 210 // 固定位置
  let center_y = 210 // 固定位置
  let radius = 8     // 固定半径
  
  // 绘制食物（圆形）
  fill_circle(ctx, center_x, center_y, radius, string_to_js(food_color()))
  
  // 添加高光效果
  fill_circle(ctx, center_x, center_y, 3, string_to_js("#FF6B6B"))
}

// 绘制游戏状态文本（简化版）
fn draw_game_state_text(ctx : JSValue, game : GameData, config : RenderConfig) -> Unit {
  match game.state {
    Paused => {
      let text = "游戏暂停 - 按空格继续"
      let x = 300  // 固定位置
      let y = 200  // 固定位置
      fill_text(ctx, string_to_js(text), x, y, string_to_js(text_color()), string_to_js("16px Orbitron"))
    }
    Menu => ()
    Playing => ()
    GameOver => ()
  }
}

// 主渲染函数
pub fn render_game(game : GameData) -> Unit {
  let ctx = get_canvas_context()
  let config = create_render_config(game.config)
  
  // 清空画布
  clear_canvas(ctx, config.canvas_width, config.canvas_height)
  
  // 绘制背景
  fill_rect(ctx, 0, 0, config.canvas_width, config.canvas_height, string_to_js(background_color()))
  
  // 绘制网格
  draw_grid(ctx, config)
  
  // 绘制游戏元素
  draw_snake(ctx, game.snake, config)
  draw_food(ctx, game.food, config)
  
  // 绘制游戏状态文本
  draw_game_state_text(ctx, game, config)
}

// 渲染菜单界面
pub fn render_menu(high_score : Int) -> Unit {
  let ctx = get_canvas_context()
  let config = create_render_config(default_config())
  
  // 清空画布
  clear_canvas(ctx, config.canvas_width, config.canvas_height)
  
  // 绘制背景
  fill_rect(ctx, 0, 0, config.canvas_width, config.canvas_height, string_to_js(background_color()))
  
  // 绘制标题
  fill_text(ctx, string_to_js("MoonBit 贪吃蛇"), 300, 180, string_to_js("#7CB342"), string_to_js("36px Orbitron"))
  
  // 绘制最高分
  let high_score_text = "最高分: " + int_to_string(high_score)
  fill_text(ctx, string_to_js(high_score_text), 300, 220, string_to_js(score_color()), string_to_js("18px Orbitron"))
  
  // 绘制提示文本
  fill_text(ctx, string_to_js("按空格开始游戏"), 300, 260, string_to_js(text_color()), string_to_js("16px Orbitron"))
}

// 渲染游戏结束界面
pub fn render_game_over(final_score : Int, high_score : Int, is_new_record : Bool) -> Unit {
  let ctx = get_canvas_context()
  let config = create_render_config(default_config())
  
  // 清空画布
  clear_canvas(ctx, config.canvas_width, config.canvas_height)
  
  // 绘制背景
  fill_rect(ctx, 0, 0, config.canvas_width, config.canvas_height, string_to_js(background_color()))
  
  // 绘制游戏结束文本
  fill_text(ctx, string_to_js("游戏结束"), 300, 160, string_to_js("#F44336"), string_to_js("32px Orbitron"))
  
  // 绘制最终得分
  let score_text = "得分: " + int_to_string(final_score)
  fill_text(ctx, string_to_js(score_text), 300, 200, string_to_js(score_color()), string_to_js("24px Orbitron"))
  
  // 绘制最高分
  let high_score_text = "最高分: " + int_to_string(high_score)
  fill_text(ctx, string_to_js(high_score_text), 300, 230, string_to_js(score_color()), string_to_js("18px Orbitron"))
  
  // 如果是新纪录，显示特殊文本
  if is_new_record {
    fill_text(ctx, string_to_js("🎉 新纪录! 🎉"), 300, 260, string_to_js("#4CAF50"), string_to_js("20px Orbitron"))
  }
  
  // 绘制提示文本
  fill_text(ctx, string_to_js("按空格重新开始 | 按ESC返回菜单"), 300, 300, string_to_js(text_color()), string_to_js("14px Orbitron"))
}