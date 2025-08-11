// 简化的贪吃蛇游戏实现 - 用于测试

// 游戏配置
const GAME_CONFIG = {
    canvas: {
        width: 600,
        height: 400
    },
    grid: {
        size: 20
    },
    snake: {
        initialLength: 3,
        speed: 150 // 毫秒
    },
    colors: {
        background: '#2D5016',
        snake: '#7CB342',
        food: '#FF5722',
        text: '#FFFFFF'
    }
};

// 游戏状态
let gameState = {
    current: 'menu', // menu, playing, paused, gameover
    score: 0,
    highScore: 0,
    snake: [],
    food: null,
    direction: { x: 1, y: 0 },
    nextDirection: { x: 1, y: 0 },
    gameLoop: null
};

// 获取Canvas和上下文
const canvas = document.getElementById('game-canvas');
const ctx = canvas.getContext('2d');

// 初始化游戏
function initGame() {
    gameState.highScore = loadHighScore();
    updateUI();
    showMenu();
}

// 开始新游戏
function startNewGame() {
    gameState.current = 'playing';
    gameState.score = 0;
    gameState.direction = { x: 1, y: 0 };
    gameState.nextDirection = { x: 1, y: 0 };
    
    // 初始化蛇
    gameState.snake = [
        { x: 10, y: 10 },
        { x: 9, y: 10 },
        { x: 8, y: 10 }
    ];
    
    // 生成食物
    generateFood();
    
    // 隐藏菜单
    hideAllScreens();
    
    // 开始游戏循环
    if (gameState.gameLoop) {
        clearInterval(gameState.gameLoop);
    }
    gameState.gameLoop = setInterval(gameUpdate, GAME_CONFIG.snake.speed);
    
    updateUI();
}

// 游戏更新循环
function gameUpdate() {
    if (gameState.current !== 'playing') {
        return;
    }
    
    // 更新方向
    gameState.direction = { ...gameState.nextDirection };
    
    // 移动蛇头
    const head = { ...gameState.snake[0] };
    head.x += gameState.direction.x;
    head.y += gameState.direction.y;
    
    // 检查墙壁碰撞
    const gridWidth = Math.floor(GAME_CONFIG.canvas.width / GAME_CONFIG.grid.size);
    const gridHeight = Math.floor(GAME_CONFIG.canvas.height / GAME_CONFIG.grid.size);
    
    if (head.x < 0 || head.x >= gridWidth || head.y < 0 || head.y >= gridHeight) {
        gameOver();
        return;
    }
    
    // 检查自身碰撞
    for (let segment of gameState.snake) {
        if (head.x === segment.x && head.y === segment.y) {
            gameOver();
            return;
        }
    }
    
    // 添加新头部
    gameState.snake.unshift(head);
    
    // 检查是否吃到食物
    if (head.x === gameState.food.x && head.y === gameState.food.y) {
        gameState.score += 10;
        generateFood();
        playSound('eat');
        updateUI();
    } else {
        // 移除尾部
        gameState.snake.pop();
    }
    
    // 渲染游戏
    render();
}

// 生成食物
function generateFood() {
    const gridWidth = Math.floor(GAME_CONFIG.canvas.width / GAME_CONFIG.grid.size);
    const gridHeight = Math.floor(GAME_CONFIG.canvas.height / GAME_CONFIG.grid.size);
    
    let newFood;
    do {
        newFood = {
            x: Math.floor(Math.random() * gridWidth),
            y: Math.floor(Math.random() * gridHeight)
        };
    } while (gameState.snake.some(segment => segment.x === newFood.x && segment.y === newFood.y));
    
    gameState.food = newFood;
}

// 渲染游戏
function render() {
    // 清空画布
    ctx.fillStyle = GAME_CONFIG.colors.background;
    ctx.fillRect(0, 0, GAME_CONFIG.canvas.width, GAME_CONFIG.canvas.height);
    
    // 绘制蛇
    ctx.fillStyle = GAME_CONFIG.colors.snake;
    for (let segment of gameState.snake) {
        ctx.fillRect(
            segment.x * GAME_CONFIG.grid.size,
            segment.y * GAME_CONFIG.grid.size,
            GAME_CONFIG.grid.size - 1,
            GAME_CONFIG.grid.size - 1
        );
    }
    
    // 绘制食物
    if (gameState.food) {
        ctx.fillStyle = GAME_CONFIG.colors.food;
        ctx.fillRect(
            gameState.food.x * GAME_CONFIG.grid.size,
            gameState.food.y * GAME_CONFIG.grid.size,
            GAME_CONFIG.grid.size - 1,
            GAME_CONFIG.grid.size - 1
        );
    }
}

// 处理输入
function handleInput(key) {
    if (gameState.current === 'playing') {
        switch (key) {
            case 'ArrowUp':
                if (gameState.direction.y !== 1) {
                    gameState.nextDirection = { x: 0, y: -1 };
                }
                break;
            case 'ArrowDown':
                if (gameState.direction.y !== -1) {
                    gameState.nextDirection = { x: 0, y: 1 };
                }
                break;
            case 'ArrowLeft':
                if (gameState.direction.x !== 1) {
                    gameState.nextDirection = { x: -1, y: 0 };
                }
                break;
            case 'ArrowRight':
                if (gameState.direction.x !== -1) {
                    gameState.nextDirection = { x: 1, y: 0 };
                }
                break;
            case ' ':
                togglePause();
                break;
            case 'Escape':
                returnToMenu();
                break;
        }
    }
}

// 暂停/继续游戏
function togglePause() {
    if (gameState.current === 'playing') {
        gameState.current = 'paused';
        if (gameState.gameLoop) {
            clearInterval(gameState.gameLoop);
            gameState.gameLoop = null;
        }
    } else if (gameState.current === 'paused') {
        gameState.current = 'playing';
        gameState.gameLoop = setInterval(gameUpdate, GAME_CONFIG.snake.speed);
    }
}

// 游戏结束
function gameOver() {
    gameState.current = 'gameover';
    
    if (gameState.gameLoop) {
        clearInterval(gameState.gameLoop);
        gameState.gameLoop = null;
    }
    
    // 检查最高分
    let isNewRecord = false;
    if (gameState.score > gameState.highScore) {
        gameState.highScore = gameState.score;
        saveHighScore(gameState.highScore);
        isNewRecord = true;
        playSound('new_record');
    } else {
        playSound('game_over');
    }
    
    updateUI();
    showGameOver(isNewRecord);
}

// 返回菜单
function returnToMenu() {
    gameState.current = 'menu';
    
    if (gameState.gameLoop) {
        clearInterval(gameState.gameLoop);
        gameState.gameLoop = null;
    }
    
    showMenu();
}

// UI 控制函数
function showMenu() {
    document.getElementById('menu-screen').classList.remove('hidden');
    document.getElementById('game-over-screen').classList.add('hidden');
    document.getElementById('loading-text').classList.add('hidden');
}

function showGameOver(isNewRecord) {
    document.getElementById('menu-screen').classList.add('hidden');
    document.getElementById('game-over-screen').classList.remove('hidden');
    document.getElementById('loading-text').classList.add('hidden');
    
    document.getElementById('final-score').textContent = gameState.score;
    document.getElementById('game-over-high-score').textContent = gameState.highScore;
    
    if (isNewRecord) {
        document.getElementById('new-record').classList.remove('hidden');
    } else {
        document.getElementById('new-record').classList.add('hidden');
    }
}

function hideAllScreens() {
    document.getElementById('menu-screen').classList.add('hidden');
    document.getElementById('game-over-screen').classList.add('hidden');
    document.getElementById('loading-text').classList.add('hidden');
}

function updateUI() {
    document.getElementById('current-score').textContent = gameState.score;
    document.getElementById('high-score').textContent = gameState.highScore;
    document.getElementById('menu-high-score').textContent = gameState.highScore;
}

// 本地存储函数
function loadHighScore() {
    const saved = localStorage.getItem('snake-high-score');
    return saved ? parseInt(saved) : 0;
}

function saveHighScore(score) {
    localStorage.setItem('snake-high-score', score.toString());
}

// 音效函数
function playSound(soundName) {
    try {
        const audioContext = new (window.AudioContext || window.webkitAudioContext)();
        const oscillator = audioContext.createOscillator();
        const gainNode = audioContext.createGain();
        
        oscillator.connect(gainNode);
        gainNode.connect(audioContext.destination);
        
        switch(soundName) {
            case 'eat':
                oscillator.frequency.value = 800;
                gainNode.gain.setValueAtTime(0.1, audioContext.currentTime);
                gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 0.1);
                oscillator.start(audioContext.currentTime);
                oscillator.stop(audioContext.currentTime + 0.1);
                break;
            case 'game_over':
                oscillator.frequency.value = 200;
                gainNode.gain.setValueAtTime(0.1, audioContext.currentTime);
                gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 0.5);
                oscillator.start(audioContext.currentTime);
                oscillator.stop(audioContext.currentTime + 0.5);
                break;
            case 'new_record':
                oscillator.frequency.value = 1000;
                gainNode.gain.setValueAtTime(0.1, audioContext.currentTime);
                gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + 0.3);
                oscillator.start(audioContext.currentTime);
                oscillator.stop(audioContext.currentTime + 0.3);
                break;
        }
        
        oscillator.type = 'square';
    } catch (e) {
        console.log('Audio not supported:', e);
    }
}

// 事件监听器
document.addEventListener('keydown', (event) => {
    handleInput(event.key);
    event.preventDefault();
});

document.getElementById('start-button').addEventListener('click', startNewGame);
document.getElementById('restart-button').addEventListener('click', startNewGame);
document.getElementById('menu-button').addEventListener('click', returnToMenu);

// 初始化游戏
initGame();

console.log('Simple Snake Game loaded successfully!');