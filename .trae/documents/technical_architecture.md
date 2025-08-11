# MoonBit贪吃蛇游戏技术架构文档

## 1. Architecture design

```mermaid
graph TD
  A[用户输入] --> B[MoonBit游戏引擎]
  B --> C[游戏状态管理]
  B --> D[渲染系统]
  B --> E[输入处理系统]
  C --> F[游戏逻辑模块]
  F --> G[蛇移动逻辑]
  F --> H[碰撞检测]
  F --> I[食物生成]
  F --> J[得分系统]
  D --> K[Canvas渲染]
  
  subgraph "MoonBit应用层"
    B
    C
    D
    E
  end
  
  subgraph "游戏逻辑层"
    F
    G
    H
    I
    J
  end
  
  subgraph "渲染层"
    K
  end
```

## 2. Technology Description

* Frontend: MoonBit + HTML5 Canvas + JavaScript FFI

* Backend: None (纯客户端游戏)

* 构建工具: MoonBit编译器 + 现代Web打包工具

## 3. Route definitions

| Route     | Purpose           |
| --------- | ----------------- |
| /         | 游戏主页面，包含所有游戏界面的容器 |
| /game     | 游戏运行状态的路由处理       |
| /menu     | 主菜单界面状态           |
| /gameover | 游戏结束界面状态          |

## 4. API definitions

### 4.1 Core API

游戏状态管理

```moonbit
// 游戏状态枚举
enum GameState {
  Menu
  Playing
  GameOver
}

// 方向枚举
enum Direction {
  Up
  Down
  Left
  Right
}

// 位置结构
struct Position {
  x : Int
  y : Int
}

// 蛇结构
struct Snake {
  body : Array[Position]
  direction : Direction
}

// 游戏状态结构
struct Game {
  state : GameState
  snake : Snake
  food : Position
  score : Int
  high_score : Int
  grid_width : Int
  grid_height : Int
}
```

游戏核心函数

```moonbit
// 初始化游戏
fn init_game() -> Game

// 更新游戏状态
fn update_game(game : Game) -> Game

// 处理用户输入
fn handle_input(game : Game, key : String) -> Game

// 移动蛇
fn move_snake(snake : Snake) -> Snake

// 检测碰撞
fn check_collision(snake : Snake, grid_width : Int, grid_height : Int) -> Bool

// 生成食物
fn generate_food(snake : Snake, grid_width : Int, grid_height : Int) -> Position

// 检测是否吃到食物
fn check_food_eaten(snake : Snake, food : Position) -> Bool

// 渲染游戏
fn render_game(game : Game) -> Unit
```

## 5. Server architecture diagram

由于这是一个纯客户端游戏，不需要服务器架构。所有逻辑都在浏览器中运行：

```mermaid
graph TD
  A[浏览器] --> B[MoonBit编译后的WASM]
  B --> C[游戏循环]
  C --> D[状态更新]
  C --> E[渲染]
  D --> F[本地存储]
  E --> G[Canvas API]
  
  subgraph "客户端运行时"
    B
    C
    D
    E
  end
```

## 6. Data model

### 6.1 Data model definition

```mermaid
erDiagram
  GAME ||--|| SNAKE : contains
  GAME ||--|| FOOD : contains
  GAME ||--|| SCORE : tracks
  SNAKE ||--|{ POSITION : composed_of
  FOOD ||--|| POSITION : located_at
  
  GAME {
    GameState state
    int grid_width
    int grid_height
    int current_score
    int high_score
  }
  
  SNAKE {
    Direction direction
    Array body
  }
  
  POSITION {
    int x
    int y
  }
  
  FOOD {
    Position location
    bool active
  }
  
  SCORE {
    int current
    int high
    int increment
  }
```

### 6.2 Data Definition Language

游戏数据结构定义（MoonBit语法）：

```moonbit
// 基础数据类型
struct Position {
  x : Int
  y : Int
} derive(Eq, Show)

// 方向枚举
enum Direction {
  Up
  Down
  Left
  Right
} derive(Eq, Show)

// 游戏状态枚举
enum GameState {
  Menu
  Playing
  Paused
  GameOver
} derive(Eq, Show)

// 蛇数据结构
struct Snake {
  body : Array[Position]
  direction : Direction
  next_direction : Direction  // 缓存下一个方向，避免快速按键导致的反向移动
} derive(Show)

// 食物数据结构
struct Food {
  position : Position
  active : Bool
} derive(Eq, Show)

// 游戏配置
struct GameConfig {
  grid_width : Int
  grid_height : Int
  initial_speed : Int
  speed_increment : Int
  points_per_food : Int
} derive(Show)

// 主游戏状态
struct GameData {
  state : GameState
  snake : Snake
  food : Food
  score : Int
  high_score : Int
  config : GameConfig
  frame_count : Int
  speed : Int
} derive(Show)

// 初始化函数
fn init_game_config() -> GameConfig {
  {
    grid_width: 30,
    grid_height: 20,
    initial_speed: 10,
    speed_increment: 1,
    points_per_food: 10
  }
}

fn init_snake() -> Snake {
  {
    body: [{ x: 15, y: 10 }, { x: 14, y: 10 }, { x: 13, y: 10 }],
    direction: Right,
    next_direction: Right
  }
}

fn init_game() -> GameData {
  let config = init_game_config()
  let snake = init_snake()
  {
    state: Menu,
    snake: snake,
    food: { position: { x: 20, y: 10 }, active: true },
    score: 0,
    high_score: load_high_score(), // 从本地存储加载
    config: config,
    frame_count: 0,
    speed: config.initial_speed
  }
}
```

本地存储接口（通过JavaScript FFI实现）：

```moonbit
// 保存最高分到本地存储
fn save_high_score(score : Int) -> Unit

// 从本地存储加载最高分
fn load_high_score() -> Int

// 保存游戏设置
fn save_game_settings(config : GameConfig) -> Unit

// 加载游戏设置
fn load_game_settings() -> GameConfig
```

