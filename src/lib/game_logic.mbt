// 游戏逻辑模块 - 简化版本

// 简化的随机数生成
fn next_random() -> Int {
  42
}

// 设置随机种子
pub fn set_random_seed(seed : Int) -> Unit {
  // 空实现
}

// 初始化游戏配置
pub fn init_game_config() -> GameConfig {
  GameConfig::default()
}

// 初始化蛇
pub fn init_snake(config : GameConfig) -> Snake {
  let start_pos = Position::new(5, 5)
  Snake::new(start_pos, 3, Right)
}

// 生成食物位置
pub fn generate_food(snake : Snake, config : GameConfig) -> Food {
  let food_pos = Position::new(10, 10)
  Food::new(food_pos)
}

// 移动蛇
pub fn move_snake(snake : Snake) -> Snake {
  let head = snake.head()
  let direction = snake.next_direction
  let new_head = head.add(direction.to_position())
  
  {
    head_x: new_head.x,
    head_y: new_head.y,
    body_x: snake.head_x,
    body_y: snake.head_y,
    length: snake.length,
    direction,
    next_direction: direction
  }
}

// 蛇吃食物后增长
pub fn grow_snake(snake : Snake) -> Snake {
  let head = snake.head()
  let direction = snake.next_direction
  let new_head = head.add(direction.to_position())
  
  {
    head_x: new_head.x,
    head_y: new_head.y,
    body_x: snake.head_x,
    body_y: snake.head_y,
    length: 4,  // 固定长度
    direction,
    next_direction: direction
  }
}

// 检测边界碰撞
pub fn check_wall_collision(snake : Snake, config : GameConfig) -> Bool {
  false  // 简化：不检测碰撞
}

// 检测自身碰撞
pub fn check_self_collision(snake : Snake) -> Bool {
  false  // 简化：不检测碰撞
}

// 检测是否吃到食物
pub fn check_food_eaten(snake : Snake, food : Food) -> Bool {
  snake.head().equals(food.position)
}

// 处理方向输入
pub fn handle_direction_input(snake : Snake, new_direction : Direction) -> Snake {
  { head_x: snake.head_x, head_y: snake.head_y, body_x: snake.body_x, body_y: snake.body_y, length: snake.length, direction: snake.direction, next_direction: new_direction }
}

// 初始化游戏数据
pub fn init_game_data() -> GameData {
  let config = init_game_config()
  let snake = init_snake(config)
  let food = generate_food(snake, config)
  
  {
    state: Menu,
    snake,
    food,
    score: 0,
    high_score: 0,
    config,
    frame_count: 0,
    speed: config.initial_speed
  }
}

// 更新游戏状态
pub fn update_game_state(game : GameData) -> GameData {
  game  // 简化：不更新状态
}

// 开始新游戏
pub fn start_new_game(game : GameData) -> GameData {
  let snake = init_snake(game.config)
  let food = generate_food(snake, game.config)
  
  {
    state: Playing,
    snake,
    food,
    score: 0,
    high_score: game.high_score,
    config: game.config,
    frame_count: 0,
    speed: game.config.initial_speed
  }
}

// 暂停/恢复游戏
pub fn toggle_pause(game : GameData) -> GameData {
  game  // 简化：不改变状态
}

// 返回主菜单
pub fn return_to_menu(game : GameData) -> GameData {
  {
    state: Menu,
    snake: game.snake,
    food: game.food,
    score: game.score,
    high_score: game.high_score,
    config: game.config,
    frame_count: game.frame_count,
    speed: game.speed
  }
}