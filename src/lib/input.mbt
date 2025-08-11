// 输入处理模块

// 键盘按键枚举
enum Key {
  ArrowUp
  ArrowDown
  ArrowLeft
  ArrowRight
  Space
  Escape
  Enter
  Unknown(String)
}

// 将字符串转换为按键枚举
pub fn string_to_key(key_str : String) -> Key {
  match key_str {
    "ArrowUp" => ArrowUp
    "ArrowDown" => ArrowDown
    "ArrowLeft" => ArrowLeft
    "ArrowRight" => ArrowRight
    "w" => ArrowUp
    "s" => ArrowDown
    "a" => ArrowLeft
    "d" => ArrowRight
    "W" => ArrowUp
    "S" => ArrowDown
    "A" => ArrowLeft
    "D" => ArrowRight
    " " => Space
    "Escape" => Escape
    "Enter" => Enter
    _ => Unknown(key_str)
  }
}

// 处理方向键输入
fn handle_direction_key(game : GameData, key : Key) -> GameData {
  let new_direction = match key {
    ArrowUp => Up
    ArrowDown => Down
    ArrowLeft => Left
    ArrowRight => Right
    _ => game.snake.direction
  }
  
  let new_snake = handle_direction_input(game.snake, new_direction)
  {
    state: game.state,
    snake: new_snake,
    food: game.food,
    score: game.score,
    high_score: game.high_score,
    config: game.config,
    frame_count: game.frame_count,
    speed: game.speed
  }
}

// 处理游戏中的按键输入
fn handle_playing_input(game : GameData, key : Key) -> GameData {
  match key {
    ArrowUp => handle_direction_key(game, key)
    ArrowDown => handle_direction_key(game, key)
    ArrowLeft => handle_direction_key(game, key)
    ArrowRight => handle_direction_key(game, key)
    Space => toggle_pause(game)
    Escape => return_to_menu(game)
    _ => game
  }
}

// 处理菜单中的按键输入
fn handle_menu_input(game : GameData, key : Key) -> GameData {
  match key {
    Space => start_new_game(game)
    Enter => start_new_game(game)
    _ => game
  }
}

// 处理暂停状态的按键输入
fn handle_paused_input(game : GameData, key : Key) -> GameData {
  match key {
    Space => toggle_pause(game)
    Escape => return_to_menu(game)
    _ => game
  }
}

// 处理游戏结束状态的按键输入
fn handle_game_over_input(game : GameData, key : Key) -> GameData {
  match key {
    Space => start_new_game(game)
    Enter => start_new_game(game)
    Escape => return_to_menu(game)
    _ => game
  }
}

// 主输入处理函数
pub fn handle_input(game : GameData, key_str : String) -> GameData {
  let key = string_to_key(key_str)
  
  match game.state {
    Menu => handle_menu_input(game, key)
    Playing => handle_playing_input(game, key)
    Paused => handle_paused_input(game, key)
    GameOver => handle_game_over_input(game, key)
  }
}