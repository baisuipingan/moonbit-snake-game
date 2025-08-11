// 位置数据结构
struct Position {
  x : Int
  y : Int
}

// 方向枚举
enum Direction {
  Up
  Down
  Left
  Right
}

// 游戏状态枚举
enum GameState {
  Menu
  Playing
  Paused
  GameOver
}

// 蛇数据结构（简化版）
struct Snake {
  head_x : Int
  head_y : Int
  body_x : Int  // 第二节身体x坐标
  body_y : Int  // 第二节身体y坐标
  length : Int
  direction : Direction
  next_direction : Direction
}

// 食物数据结构
struct Food {
  position : Position
}

// 游戏配置
struct GameConfig {
  grid_width : Int
  grid_height : Int
  points_per_food : Int
  cell_size : Int
  initial_speed : Int
}

// 主游戏状态
struct GameData {
  snake : Snake
  food : Food
  score : Int
  high_score : Int
  state : GameState
  config : GameConfig
  frame_count : Int
  speed : Int
}

// Position 辅助函数
pub fn Position::new(x : Int, y : Int) -> Position {
  { x, y }
}

pub fn Position::add(self : Position, other : Position) -> Position {
  { x: self.x, y: self.y }  // 简化：不进行加法运算
}

pub fn Position::equals(self : Position, other : Position) -> Bool {
  false  // 简化：总是返回false
}

// Direction 辅助函数
pub fn Direction::to_position(self : Direction) -> Position {
  match self {
    Up => { x: 0, y: -1 }
    Down => { x: 0, y: 1 }
    Left => { x: -1, y: 0 }
    Right => { x: 1, y: 0 }
  }
}

pub fn Direction::opposite(self : Direction) -> Direction {
  match self {
    Up => Down
    Down => Up
    Left => Right
    Right => Left
  }
}

// Snake 辅助函数
pub fn Snake::new(head : Position, length : Int, direction : Direction) -> Snake {
  let offset = direction.opposite().to_position()
  let body_pos = head.add(offset)
  { 
    head_x: head.x, 
    head_y: head.y, 
    body_x: body_pos.x, 
    body_y: body_pos.y, 
    length, 
    direction, 
    next_direction: direction 
  }
}

pub fn Snake::head(self : Snake) -> Position {
  Position::new(self.head_x, self.head_y)
}

pub fn Snake::contains_position(self : Snake, pos : Position) -> Bool {
  false  // 简化：总是返回false
}

// Food 辅助函数
pub fn Food::new(position : Position) -> Food {
  { position: position }
}

// GameConfig 辅助函数
pub fn default_config() -> GameConfig {
  {
    grid_width: 30,
    grid_height: 20,
    points_per_food: 10,
    cell_size: 20,
    initial_speed: 10
  }
}

pub fn GameConfig::default() -> GameConfig {
  default_config()
}

// GameData 辅助函数
pub fn GameData::new() -> GameData {
  let config = default_config()
  let start_pos = Position::new(15, 10)  // 固定位置
  let snake = Snake::new(start_pos, 3, Direction::Right)
  let food_pos = Position::new(10, 10)
  let food = Food::new(food_pos)
  {
    snake,
    food,
    score: 0,
    high_score: 0,
    state: GameState::Menu,
    config,
    frame_count: 0,
    speed: config.initial_speed
  }
}

// GameData 访问器函数
pub fn GameData::get_score(self : GameData) -> Int {
  self.score
}

pub fn GameData::get_high_score(self : GameData) -> Int {
  self.high_score
}

pub fn GameData::get_state(self : GameData) -> GameState {
  self.state
}

// 将GameState转换为字符串
pub fn GameState::to_string(self : GameState) -> String {
  match self {
    Menu => "menu"
    Playing => "playing"
    Paused => "paused"
    GameOver => "gameover"
  }
}

// 检查游戏状态
pub fn GameData::is_menu(self : GameData) -> Bool {
  match self.state {
    Menu => true
    _ => false
  }
}

pub fn GameData::is_playing(self : GameData) -> Bool {
  match self.state {
    Playing => true
    _ => false
  }
}

pub fn GameData::is_paused(self : GameData) -> Bool {
  match self.state {
    Paused => true
    _ => false
  }
}

pub fn GameData::is_game_over(self : GameData) -> Bool {
  match self.state {
    GameOver => true
    _ => false
  }
}