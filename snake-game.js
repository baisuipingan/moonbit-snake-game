// JavaScript 胶水代码 - MoonBit 与浏览器的桥接

// 游戏状态
let gameState = {
    canvas: null,
    ctx: null,
    moonbitModule: null,
    isInitialized: false
};

// Canvas 相关函数
window.get_canvas_context = function() {
    if (!gameState.canvas) {
        gameState.canvas = document.getElementById('game-canvas');
        gameState.ctx = gameState.canvas.getContext('2d');
    }
    return gameState.ctx;
};

window.clear_canvas = function(ctx, width, height) {
    ctx.clearRect(0, 0, width, height);
};

window.fill_rect = function(ctx, x, y, width, height, color) {
    ctx.fillStyle = color;
    ctx.fillRect(x, y, width, height);
};

window.stroke_rect = function(ctx, x, y, width, height, color) {
    ctx.strokeStyle = color;
    ctx.lineWidth = 1;
    ctx.strokeRect(x, y, width, height);
};

window.fill_circle = function(ctx, x, y, radius, color) {
    ctx.fillStyle = color;
    ctx.beginPath();
    ctx.arc(x, y, radius, 0, 2 * Math.PI);
    ctx.fill();
};

window.fill_text = function(ctx, text, x, y, color, font) {
    ctx.fillStyle = color;
    ctx.font = font;
    ctx.textAlign = 'center';
    ctx.textBaseline = 'middle';
    ctx.fillText(text, x, y);
};

window.set_canvas_size = function(ctx, width, height) {
    if (gameState.canvas) {
        gameState.canvas.width = width;
        gameState.canvas.height = height;
    }
};

// 本地存储相关函数
window.js_save_high_score = function(score) {
    localStorage.setItem('snake-high-score', score.toString());
};

window.js_load_high_score = function() {
    const saved = localStorage.getItem('snake-high-score');
    return saved ? parseInt(saved) : 0;
};

window.js_save_game_settings = function(settings) {
    localStorage.setItem('snake-game-settings', settings);
};

window.js_load_game_settings = function() {
    return localStorage.getItem('snake-game-settings') || '';
};

// 时间相关函数
window.js_get_current_time = function() {
    return Date.now();
};

window.js_set_timeout = function(callback, delay) {
    return setTimeout(callback, delay);
};

window.js_set_interval = function(callback, interval) {
    return setInterval(callback, interval);
};

window.js_clear_timeout = function(id) {
    clearTimeout(id);
};

window.js_clear_interval = function(id) {
    clearInterval(id);
};

// 游戏界面控制函数
window.js_show_menu = function() {
    document.getElementById('menu-screen').classList.remove('hidden');
    document.getElementById('game-over-screen').classList.add('hidden');
    document.getElementById('loading-text').classList.add('hidden');
};

window.js_show_game_over = function(score, highScore, isNewRecord) {
    document.getElementById('menu-screen').classList.add('hidden');
    document.getElementById('game-over-screen').classList.remove('hidden');
    document.getElementById('loading-text').classList.add('hidden');
    
    document.getElementById('final-score').textContent = score;
    document.getElementById('game-over-high-score').textContent = highScore;
    
    if (isNewRecord) {
        document.getElementById('new-record').classList.remove('hidden');
    } else {
        document.getElementById('new-record').classList.add('hidden');
    }
};

window.js_update_score_display = function(score) {
    document.getElementById('current-score').textContent = score;
};

window.js_hide_all_screens = function() {
    document.getElementById('menu-screen').classList.add('hidden');
    document.getElementById('game-over-screen').classList.add('hidden');
    document.getElementById('loading-text').classList.add('hidden');
};

// 音频相关函数（简单实现）
const audioContext = new (window.AudioContext || window.webkitAudioContext)();

function createBeep(frequency, duration, volume = 0.1) {
    const oscillator = audioContext.createOscillator();
    const gainNode = audioContext.createGain();
    
    oscillator.connect(gainNode);
    gainNode.connect(audioContext.destination);
    
    oscillator.frequency.value = frequency;
    oscillator.type = 'square';
    
    gainNode.gain.setValueAtTime(volume, audioContext.currentTime);
    gainNode.gain.exponentialRampToValueAtTime(0.01, audioContext.currentTime + duration);
    
    oscillator.start(audioContext.currentTime);
    oscillator.stop(audioContext.currentTime + duration);
}

window.js_play_sound = function(soundName) {
    try {
        switch(soundName) {
            case 'eat':
                createBeep(800, 0.1);
                break;
            case 'game_over':
                createBeep(200, 0.5);
                break;
            case 'move':
                createBeep(400, 0.05, 0.02);
                break;
            case 'new_record':
                // 播放一系列上升音调
                setTimeout(() => createBeep(523, 0.2), 0);
                setTimeout(() => createBeep(659, 0.2), 200);
                setTimeout(() => createBeep(784, 0.2), 400);
                setTimeout(() => createBeep(1047, 0.4), 600);
                break;
        }
    } catch (e) {
        console.log('Audio not supported:', e);
    }
};

window.js_stop_all_sounds = function() {
    // 简单实现：创建新的音频上下文
    try {
        audioContext.close();
    } catch (e) {
        console.log('Could not close audio context:', e);
    }
};

// 游戏初始化和事件处理
function initializeGame() {
    // 等待MoonBit模块加载
    if (typeof window.init_game === 'function') {
        gameState.isInitialized = true;
        
        // 初始化游戏
        window.init_game();
        
        // 设置事件监听器
        setupEventListeners();
        
        // 隐藏加载界面
        document.getElementById('loading-text').classList.add('hidden');
        
        console.log('MoonBit Snake Game initialized successfully!');
    } else {
        // 如果MoonBit模块还没加载，等待一段时间后重试
        setTimeout(initializeGame, 100);
    }
}

function setupEventListeners() {
    // 键盘事件
    document.addEventListener('keydown', (event) => {
        if (gameState.isInitialized && typeof window.handle_input === 'function') {
            event.preventDefault();
            window.handle_input(event.key);
        }
    });
    
    // 按钮事件
    document.getElementById('start-button').addEventListener('click', () => {
        if (gameState.isInitialized && typeof window.start_new_game === 'function') {
            window.start_new_game();
        }
    });
    
    document.getElementById('restart-button').addEventListener('click', () => {
        if (gameState.isInitialized && typeof window.start_new_game === 'function') {
            window.start_new_game();
        }
    });
    
    document.getElementById('menu-button').addEventListener('click', () => {
        if (gameState.isInitialized && typeof window.return_to_menu === 'function') {
            window.return_to_menu();
        }
    });
    
    // 防止页面滚动
    document.addEventListener('keydown', (event) => {
        if (['ArrowUp', 'ArrowDown', 'ArrowLeft', 'ArrowRight', ' '].includes(event.key)) {
            event.preventDefault();
        }
    });
    
    // 窗口失去焦点时暂停游戏
    window.addEventListener('blur', () => {
        if (gameState.isInitialized && typeof window.get_game_state === 'function') {
            const state = window.get_game_state();
            if (state === 'playing' && typeof window.toggle_pause === 'function') {
                window.toggle_pause();
            }
        }
    });
}

// 更新UI显示
function updateUI() {
    if (gameState.isInitialized) {
        if (typeof window.get_current_score === 'function') {
            const score = window.get_current_score();
            document.getElementById('current-score').textContent = score;
        }
        
        if (typeof window.get_high_score === 'function') {
            const highScore = window.get_high_score();
            document.getElementById('high-score').textContent = highScore;
            document.getElementById('menu-high-score').textContent = highScore;
        }
    }
}

// 定期更新UI
setInterval(updateUI, 100);

// 页面加载完成后初始化游戏
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', initializeGame);
} else {
    initializeGame();
}

// 导出一些有用的函数供调试使用
window.gameDebug = {
    getGameState: () => gameState,
    resetGame: () => {
        if (typeof window.reset_game === 'function') {
            window.reset_game();
        }
    },
    getStats: () => {
        if (typeof window.get_game_stats === 'function') {
            return JSON.parse(window.get_game_stats());
        }
        return {};
    },
    setDifficulty: (difficulty) => {
        if (typeof window.set_difficulty === 'function') {
            window.set_difficulty(difficulty);
        }
    }
};

console.log('Snake Game JavaScript bridge loaded. Use window.gameDebug for debugging.');