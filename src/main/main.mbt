// 主程序模块 - 简化版本

// 主函数
fn main {
  let game_data = @moonbit/snake/lib.init_game_data()
  @moonbit/snake/lib.render_menu(game_data.get_high_score())
}

// 初始化游戏
pub fn init_game() -> Unit {
  let game_data = @moonbit/snake/lib.init_game_data()
  @moonbit/snake/lib.render_menu(game_data.get_high_score())
}

// 更新游戏状态
pub fn update_game(game: @moonbit/snake/lib.GameData) -> @moonbit/snake/lib.GameData {
  let new_game = @moonbit/snake/lib.update_game_state(game)
  @moonbit/snake/lib.render_game(new_game)
  new_game
}

// 处理用户输入
pub fn handle_input(game: @moonbit/snake/lib.GameData, key: String) -> @moonbit/snake/lib.GameData {
  let new_game = @moonbit/snake/lib.handle_input(game, key)
  
  // 根据游戏状态渲染
  if new_game.is_menu() {
    @moonbit/snake/lib.render_menu(new_game.get_high_score())
  } else if new_game.is_playing() {
    @moonbit/snake/lib.render_game(new_game)
  } else if new_game.is_paused() {
    @moonbit/snake/lib.render_game(new_game)
  } else if new_game.is_game_over() {
    @moonbit/snake/lib.render_game_over(new_game.get_score(), new_game.get_high_score(), false)
  }
  
  new_game
}

// 获取游戏状态
pub fn get_game_state(game: @moonbit/snake/lib.GameData) -> String {
  game.get_state().to_string()
}

// 获取当前分数
pub fn get_current_score(game: @moonbit/snake/lib.GameData) -> Int {
  game.get_score()
}

// 获取最高分
pub fn get_high_score(game: @moonbit/snake/lib.GameData) -> Int {
  game.get_high_score()
}

// 开始新游戏
pub fn start_new_game(game: @moonbit/snake/lib.GameData) -> @moonbit/snake/lib.GameData {
  let new_game = @moonbit/snake/lib.start_new_game(game)
  @moonbit/snake/lib.render_game(new_game)
  new_game
}

// 返回菜单
pub fn return_to_menu(game: @moonbit/snake/lib.GameData) -> @moonbit/snake/lib.GameData {
  let new_game = @moonbit/snake/lib.return_to_menu(game)
  @moonbit/snake/lib.render_menu(new_game.get_high_score())
  new_game
}

// 切换暂停
pub fn toggle_pause(game: @moonbit/snake/lib.GameData) -> @moonbit/snake/lib.GameData {
  let new_game = @moonbit/snake/lib.toggle_pause(game)
  @moonbit/snake/lib.render_game(new_game)
  new_game
}