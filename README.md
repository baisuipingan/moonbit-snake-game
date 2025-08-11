# MoonBit Snake Game

一个使用 MoonBit 语言开发的经典贪吃蛇游戏，采用 HTML5 Canvas 进行渲染。

## 功能特性

- 🐍 经典贪吃蛇游戏玩法
- 🎮 流畅的键盘控制
- 🏆 本地高分记录
- 🎨 现代化的像素艺术风格界面
- 🔊 简单的音效系统
- 📱 响应式设计
- ⚡ 高性能的 MoonBit 核心逻辑

## 技术栈

- **核心逻辑**: MoonBit 语言
- **渲染**: HTML5 Canvas API
- **界面**: HTML + CSS
- **交互**: JavaScript FFI
- **存储**: LocalStorage

## 项目结构

```
moonbit-snake/
├── src/
│   └── main.mbt          # 主程序入口
├── lib/
│   ├── types.mbt         # 游戏数据结构定义
│   ├── game_logic.mbt    # 游戏核心逻辑
│   ├── render.mbt        # 渲染系统
│   ├── input.mbt         # 输入处理
│   └── ffi.mbt          # JavaScript FFI 接口
├── index.html           # 游戏主页面
├── snake-game.js        # JavaScript 胶水代码
├── moon.pkg.json        # MoonBit 包配置
├── moon.mod.json        # MoonBit 模块配置
└── README.md           # 项目说明
```

## 安装和运行

### 前置要求

- MoonBit 编译器 (最新版本)
- 现代浏览器 (支持 HTML5 Canvas)
- 本地 HTTP 服务器 (可选，用于本地开发)

### 编译步骤

1. 克隆或下载项目到本地

2. 在项目根目录执行编译命令：
   ```bash
   moon build --target js
   ```

3. 编译完成后，使用 HTTP 服务器运行项目：
   ```bash
   # 使用 Python 3
   python -m http.server 8000
   
   # 或使用 Node.js
   npx serve .
   
   # 或使用其他 HTTP 服务器
   ```

4. 在浏览器中访问 `http://localhost:8000`

### 直接运行

如果你有编译好的版本，可以直接在支持本地文件的浏览器中打开 `index.html`。

## 游戏操作

### 键盘控制

- **方向键** 或 **WASD**: 控制蛇的移动方向
- **空格键**: 暂停/继续游戏
- **Enter**: 开始新游戏或重新开始
- **Escape**: 返回主菜单

### 游戏规则

1. 控制蛇吃掉红色的食物
2. 每吃一个食物，蛇身变长，得分增加
3. 避免撞到墙壁或自己的身体
4. 游戏结束时会显示最终得分和历史最高分

## 开发说明

### MoonBit 模块说明

- **types.mbt**: 定义游戏中使用的所有数据结构，包括位置、方向、蛇、食物等
- **game_logic.mbt**: 实现游戏的核心逻辑，包括蛇的移动、碰撞检测、食物生成等
- **render.mbt**: 负责游戏的渲染，包括绘制蛇、食物、界面等
- **input.mbt**: 处理用户输入和游戏状态管理
- **ffi.mbt**: 定义与 JavaScript 的接口函数
- **main.mbt**: 主程序，整合所有模块并提供对外接口

### JavaScript 桥接

`snake-game.js` 文件实现了 MoonBit 与浏览器 API 之间的桥接，包括：

- Canvas 绘图操作
- 本地存储管理
- 音效播放
- 用户界面控制
- 事件处理

### 自定义和扩展

你可以通过修改以下内容来自定义游戏：

1. **游戏参数**: 在 `types.mbt` 中修改 `default_config()` 函数
2. **视觉样式**: 在 `render.mbt` 中修改颜色和绘制逻辑
3. **游戏逻辑**: 在 `game_logic.mbt` 中添加新的游戏机制
4. **界面样式**: 在 `index.html` 中修改 CSS 样式

## 性能特点

- MoonBit 编译为高效的 JavaScript 代码
- 60 FPS 的流畅游戏体验
- 最小化的内存分配
- 优化的碰撞检测算法

## 浏览器兼容性

- Chrome 60+
- Firefox 55+
- Safari 12+
- Edge 79+

## 许可证

Apache-2.0 License

## 贡献

欢迎提交 Issue 和 Pull Request！

## 更新日志

### v0.1.0
- 初始版本发布
- 实现基本的贪吃蛇游戏功能
- 支持本地高分记录
- 现代化的用户界面