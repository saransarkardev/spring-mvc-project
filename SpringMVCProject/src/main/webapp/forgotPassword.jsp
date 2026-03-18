<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Password Generator — Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Share+Tech+Mono&family=Bebas+Neue&family=Space+Grotesk:wght@300;400;500&display=swap" rel="stylesheet">
    <style>
        :root {
            --bg:      #050508;
            --surface: #0c0c14;
            --neon-a:  #00ffe0;
            --neon-b:  #ff2d6b;
            --neon-c:  #b400ff;
            --text:    #d8deff;
            --muted:   #4a4a6a;
            --mono:    'Share Tech Mono', monospace;
            --display: 'Bebas Neue', sans-serif;
            --body:    'Space Grotesk', sans-serif;
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }

        body {
            min-height: 100vh;
            display: flex; align-items: center; justify-content: center;
            background: var(--bg);
            font-family: var(--body);
            color: var(--text);
            position: relative; overflow: hidden;
            padding: 40px 16px;
        }

        /* Scanlines */
        body::before {
            content: '';
            position: fixed; inset: 0;
            background: repeating-linear-gradient(
                    0deg,
                    transparent, transparent 2px,
                    rgba(0,0,0,0.18) 2px, rgba(0,0,0,0.18) 4px
            );
            pointer-events: none; z-index: 100;
            animation: scanPan 12s linear infinite;
        }
        @keyframes scanPan { to { background-position: 0 200px; } }

        /* Noise */
        body::after {
            content: '';
            position: fixed; inset: 0;
            background-image: url("data:image/svg+xml,%3Csvg viewBox='0 0 256 256' xmlns='http://www.w3.org/2000/svg'%3E%3Cfilter id='n'%3E%3CfeTurbulence type='fractalNoise' baseFrequency='0.9' numOctaves='4' stitchTiles='stitch'/%3E%3C/filter%3E%3Crect width='100%25' height='100%25' filter='url(%23n)' opacity='0.04'/%3E%3C/svg%3E");
            opacity: 0.55; pointer-events: none; z-index: 99;
        }

        /* Grid */
        .grid-bg {
            position: fixed; inset: 0; pointer-events: none; z-index: 1;
            background-image:
                    linear-gradient(rgba(0,255,224,0.03) 1px, transparent 1px),
                    linear-gradient(90deg, rgba(0,255,224,0.03) 1px, transparent 1px);
            background-size: 48px 48px;
        }

        /* Blobs */
        .blob { position: fixed; border-radius: 50%; pointer-events: none; z-index: 1; filter: blur(90px); }
        .blob-1 {
            width: 420px; height: 420px;
            background: radial-gradient(circle, rgba(0,255,224,0.1), transparent 70%);
            top: -120px; left: -80px;
            animation: drift1 14s ease-in-out infinite alternate;
        }
        .blob-2 {
            width: 360px; height: 360px;
            background: radial-gradient(circle, rgba(255,45,107,0.08), transparent 70%);
            bottom: -80px; right: -60px;
            animation: drift2 17s ease-in-out infinite alternate;
        }
        @keyframes drift1 { to { transform: translate(40px, 50px); } }
        @keyframes drift2 { to { transform: translate(-30px, -40px); } }

        /* Corners */
        .corner { position: fixed; width: 60px; height: 60px; pointer-events: none; z-index: 5; }
        .corner::before, .corner::after { content: ''; position: absolute; background: var(--neon-a); }
        .corner::before { width: 100%; height: 1px; top: 0; left: 0; box-shadow: 0 0 8px var(--neon-a); }
        .corner::after  { width: 1px; height: 100%; top: 0; left: 0; box-shadow: 0 0 8px var(--neon-a); }
        .corner.tl { top: 24px; left: 24px; }
        .corner.tr { top: 24px; right: 24px; transform: scaleX(-1); }
        .corner.bl { bottom: 24px; left: 24px; transform: scaleY(-1); }
        .corner.br { bottom: 24px; right: 24px; transform: scale(-1); }

        /* Status bar */
        .status-bar {
            position: fixed; top: 0; left: 0; right: 0; z-index: 50;
            height: 28px;
            background: rgba(0,255,224,0.04);
            border-bottom: 1px solid rgba(0,255,224,0.1);
            display: flex; align-items: center; justify-content: space-between;
            padding: 0 20px;
            font-family: var(--mono); font-size: 10px; color: var(--muted);
            animation: fadeDown 0.5s ease both;
        }
        .status-dot {
            display: inline-block; width: 6px; height: 6px; border-radius: 50%;
            background: var(--neon-a); box-shadow: 0 0 6px var(--neon-a);
            margin-right: 6px; animation: pulse 2s ease-in-out infinite;
        }
        @keyframes pulse    { 0%,100%{ opacity:1 } 50%{ opacity:0.3 } }
        @keyframes fadeDown { from { opacity:0; transform:translateY(-8px); } to { opacity:1; transform:translateY(0); } }

        /* ── Card ── */
        .card {
            position: relative; z-index: 10;
            width: 100%; max-width: 440px;
            background: rgba(12,12,20,0.88);
            border: 1px solid rgba(0,255,224,0.13);
            border-radius: 4px;
            backdrop-filter: blur(20px);
            box-shadow:
                    0 0 0 1px rgba(0,255,224,0.04),
                    0 40px 100px rgba(0,0,0,0.72),
                    inset 0 1px 0 rgba(0,255,224,0.06);
            animation: cardIn 0.8s cubic-bezier(0.16,1,0.3,1) both;
        }
        @keyframes cardIn {
            from { opacity:0; transform:translateY(30px) scale(0.97); }
            to   { opacity:1; transform:translateY(0) scale(1); }
        }

        /* top bar */
        .card-topbar {
            height: 36px;
            background: rgba(0,255,224,0.04);
            border-bottom: 1px solid rgba(0,255,224,0.1);
            border-radius: 4px 4px 0 0;
            display: flex; align-items: center; gap: 8px; padding: 0 16px;
        }
        .dot { width: 8px; height: 8px; border-radius: 50%; }
        .dot-r { background: var(--neon-b); box-shadow: 0 0 6px var(--neon-b); }
        .dot-y { background: #ffcc00;       box-shadow: 0 0 6px #ffcc00; }
        .dot-g { background: var(--neon-a); box-shadow: 0 0 6px var(--neon-a); }
        .card-topbar span { margin-left: auto; font-family: var(--mono); font-size: 10px; color: var(--muted); }

        .card-body { padding: 36px 40px 36px; }

        /* heading */
        .tag {
            font-family: var(--mono); font-size: 10px; letter-spacing: 0.2em;
            text-transform: uppercase; color: var(--neon-b);
            margin-bottom: 6px;
            opacity: 0; animation: slideUp 0.6s 0.2s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        h1 {
            font-family: var(--display); font-size: 46px; line-height: 0.95;
            letter-spacing: 2px; color: #fff;
            text-shadow: 0 0 30px rgba(0,255,224,0.12);
            margin-bottom: 8px;
            opacity: 0; animation: slideUp 0.6s 0.28s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        h1 .hl { color: var(--neon-a); text-shadow: 0 0 20px var(--neon-a), 0 0 60px rgba(0,255,224,0.25); }
        .sub {
            font-size: 13px; color: var(--muted); font-weight: 300; line-height: 1.6;
            margin-bottom: 28px;
            opacity: 0; animation: slideUp 0.6s 0.35s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        /* ── Password output box ── */
        .pw-box {
            display: flex; align-items: center; gap: 8px;
            background: rgba(0,255,224,0.03);
            border: 1px solid rgba(0,255,224,0.12);
            border-left: 2px solid var(--muted);
            border-radius: 0 3px 3px 0;
            padding: 13px 14px;
            margin-bottom: 14px;
            min-height: 50px;
            transition: border-color 0.3s, box-shadow 0.3s;
            opacity: 0; animation: slideUp 0.6s 0.42s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .pw-box.active {
            border-left-color: var(--neon-a);
            border-color: rgba(0,255,224,0.35);
            box-shadow: 0 0 20px rgba(0,255,224,0.07), inset 0 0 20px rgba(0,255,224,0.03);
        }
        .pw-text {
            flex: 1; min-width: 0;
            font-family: var(--mono);
            font-size: 13px; color: var(--neon-a);
            letter-spacing: 0.08em;
            word-break: break-all; line-height: 1.5;
        }
        .pw-text.empty {
            color: var(--muted);
            font-size: 12px; letter-spacing: 0.05em;
        }
        .copy-btn {
            background: rgba(0,255,224,0.06);
            border: 1px solid rgba(0,255,224,0.18);
            border-radius: 3px; cursor: pointer;
            color: var(--neon-a); font-family: var(--mono); font-size: 10px;
            letter-spacing: 0.1em; padding: 5px 10px;
            flex-shrink: 0;
            transition: all 0.2s ease;
        }
        .copy-btn:hover {
            background: rgba(0,255,224,0.14);
            box-shadow: 0 0 10px rgba(0,255,224,0.15);
        }

        /* ── Strength bar ── */
        .strength-wrap {
            margin-bottom: 20px;
            opacity: 0; animation: slideUp 0.6s 0.48s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .strength-label {
            display: flex; justify-content: space-between;
            font-family: var(--mono); font-size: 10px; color: var(--muted);
            margin-bottom: 7px; letter-spacing: 0.12em; text-transform: uppercase;
        }
        .strength-track {
            height: 3px; background: rgba(255,255,255,0.06);
            border-radius: 2px; overflow: hidden;
        }
        .strength-fill {
            height: 100%; width: 0%;
            border-radius: 2px;
            transition: width 0.5s cubic-bezier(0.22,1,0.36,1), background 0.4s;
        }

        /* ── Options ── */
        .options {
            display: grid; grid-template-columns: 1fr 1fr;
            gap: 8px; margin-bottom: 20px;
            opacity: 0; animation: slideUp 0.6s 0.54s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .option {
            display: flex; align-items: center; gap: 8px;
            background: rgba(0,255,224,0.03);
            border: 1px solid rgba(0,255,224,0.1);
            border-radius: 3px; padding: 10px 12px;
            cursor: pointer;
            transition: border-color 0.22s, background 0.22s;
        }
        .option:hover {
            border-color: rgba(0,255,224,0.3);
            background: rgba(0,255,224,0.06);
        }
        .option input[type="checkbox"] {
            accent-color: var(--neon-a); width: 13px; height: 13px;
            cursor: pointer; flex-shrink: 0;
        }
        .option label {
            font-family: var(--mono); font-size: 11px; letter-spacing: 0.08em;
            color: var(--muted); cursor: pointer; text-transform: uppercase;
        }

        /* ── Length slider ── */
        .slider-wrap {
            margin-bottom: 24px;
            opacity: 0; animation: slideUp 0.6s 0.60s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .slider-header {
            display: flex; justify-content: space-between; align-items: center;
            font-family: var(--mono); font-size: 10px; color: var(--muted);
            margin-bottom: 10px; letter-spacing: 0.12em; text-transform: uppercase;
        }
        .slider-header span {
            font-family: var(--display); font-size: 22px; letter-spacing: 2px;
            color: var(--neon-a); text-shadow: 0 0 10px var(--neon-a);
        }
        input[type="range"] {
            -webkit-appearance: none; appearance: none;
            width: 100%; height: 3px;
            background: rgba(0,255,224,0.12);
            border-radius: 2px; outline: none; cursor: pointer;
        }
        input[type="range"]::-webkit-slider-thumb {
            -webkit-appearance: none; appearance: none;
            width: 14px; height: 14px; border-radius: 50%;
            background: var(--neon-a);
            box-shadow: 0 0 8px var(--neon-a);
            cursor: pointer; transition: transform 0.15s;
        }
        input[type="range"]::-webkit-slider-thumb:hover { transform: scale(1.25); }

        /* ── Generate button ── */
        .gen-btn {
            width: 100%;
            background: rgba(0,255,224,0.08);
            color: var(--neon-a);
            border: 1px solid rgba(0,255,224,0.35);
            border-radius: 3px; padding: 14px 0;
            font-family: var(--mono); font-size: 12px; letter-spacing: 0.14em;
            text-transform: uppercase; cursor: pointer;
            box-shadow: 0 0 16px rgba(0,255,224,0.1), inset 0 0 12px rgba(0,255,224,0.04);
            transition: all 0.22s ease;
            position: relative; overflow: hidden;
            opacity: 0; animation: slideUp 0.6s 0.66s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .gen-btn::after {
            content: '';
            position: absolute; top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0,255,224,0.1), transparent);
            transition: left 0.4s ease;
        }
        .gen-btn:hover::after { left: 100%; }
        .gen-btn:hover {
            background: rgba(0,255,224,0.14);
            border-color: var(--neon-a);
            box-shadow: 0 0 28px rgba(0,255,224,0.22), inset 0 0 16px rgba(0,255,224,0.08);
            transform: translateY(-2px);
        }
        .gen-btn:active { transform: translateY(0); }

        /* ── Divider ── */
        .divider {
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(0,255,224,0.12), transparent);
            margin: 22px 0 18px;
            opacity: 0; animation: slideUp 0.6s 0.72s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        /* ── Back link ── */
        .back-link {
            display: block; text-align: center;
            font-family: var(--mono); font-size: 11px; letter-spacing: 0.1em;
            color: var(--muted); text-decoration: none;
            transition: color 0.2s; position: relative;
            opacity: 0; animation: slideUp 0.6s 0.76s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .back-link::after {
            content: ''; position: absolute; left: 50%; transform: translateX(-50%);
            bottom: -2px; width: 0; height: 1px;
            background: var(--neon-a); box-shadow: 0 0 6px var(--neon-a);
            transition: width 0.25s;
        }
        .back-link:hover { color: var(--neon-a); }
        .back-link:hover::after { width: 80px; }

        @keyframes slideUp {
            from { opacity:0; transform:translateY(16px); }
            to   { opacity:1; transform:translateY(0); }
        }
    </style>
</head>
<body>

<div class="corner tl"></div>
<div class="corner tr"></div>
<div class="corner bl"></div>
<div class="corner br"></div>

<div class="grid-bg"></div>
<div class="blob blob-1"></div>
<div class="blob blob-2"></div>

<div class="status-bar">
    <span><span class="status-dot"></span>SYS ONLINE &nbsp;|&nbsp; SESSION ACTIVE</span>
    <span id="clock"></span>
    <span>v2.4.1 &nbsp;|&nbsp; NODE-07</span>
</div>

<div class="card">
    <div class="card-topbar">
        <div class="dot dot-r"></div>
        <div class="dot dot-y"></div>
        <div class="dot dot-g"></div>
        <span>security.passwd_gen &nbsp;—&nbsp; key forge</span>
    </div>

    <div class="card-body">
        <p class="tag">// security.exec</p>
        <h1>GENERATE <span class="hl">KEY</span></h1>
        <p class="sub">Create a strong, secure password instantly.</p>

        <div class="pw-box" id="pw-box">
            <div class="pw-text empty" id="pw-output">awaiting generation...</div>
            <button class="copy-btn" id="copy-btn" onclick="copyPw()">COPY</button>
        </div>

        <div class="strength-wrap">
            <div class="strength-label">
                <span>// strength</span>
                <span id="strength-text">—</span>
            </div>
            <div class="strength-track"><div class="strength-fill" id="strength-fill"></div></div>
        </div>

        <div class="options">
            <div class="option"><input type="checkbox" id="opt-upper" checked><label for="opt-upper">Uppercase</label></div>
            <div class="option"><input type="checkbox" id="opt-lower" checked><label for="opt-lower">Lowercase</label></div>
            <div class="option"><input type="checkbox" id="opt-num" checked><label for="opt-num">Numbers</label></div>
            <div class="option"><input type="checkbox" id="opt-sym"><label for="opt-sym">Symbols</label></div>
        </div>

        <div class="slider-wrap">
            <div class="slider-header">
                // length
                <span id="len-label">16</span>
            </div>
            <input type="range" min="8" max="32" value="16" id="len-slider"
                   oninput="document.getElementById('len-label').textContent=this.value">
        </div>

        <button class="gen-btn" onclick="generatePassword()">[ ⟳ GENERATE PASSWORD ]</button>

        <div class="divider"></div>
        <a href="login.jsp" class="back-link">→ Back to Login</a>
    </div>
</div>

<script>
    // Clock
    function tick() {
        const now = new Date();
        const t = now.toTimeString().split(' ')[0];
        const d = now.toLocaleDateString('en-GB').replace(/\//g, '.');
        document.getElementById('clock').textContent = d + ' · ' + t;
    }
    tick(); setInterval(tick, 1000);

    function generatePassword() {
        const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
        const lower = 'abcdefghijklmnopqrstuvwxyz';
        const nums  = '0123456789';
        const syms  = '!@#$%^&*()_+-=[]{}|;:,.<>?';
        let pool = '';
        if (document.getElementById('opt-upper').checked) pool += upper;
        if (document.getElementById('opt-lower').checked) pool += lower;
        if (document.getElementById('opt-num').checked)   pool += nums;
        if (document.getElementById('opt-sym').checked)   pool += syms;
        if (!pool) pool = lower;

        const len = parseInt(document.getElementById('len-slider').value);
        let pw = '';
        for (let i = 0; i < len; i++) pw += pool[Math.floor(Math.random() * pool.length)];

        const out = document.getElementById('pw-output');
        out.textContent = pw;
        out.classList.remove('empty');
        document.getElementById('pw-box').classList.add('active');

        let score = 0;
        if (/[A-Z]/.test(pw)) score++;
        if (/[a-z]/.test(pw)) score++;
        if (/[0-9]/.test(pw)) score++;
        if (/[^A-Za-z0-9]/.test(pw)) score++;
        if (len >= 20) score++;

        const levels = [
            { w:'20%', bg:'#ff2d6b', t:'WEAK' },
            { w:'40%', bg:'#ff6b2d', t:'FAIR' },
            { w:'60%', bg:'#ffcc00', t:'MODERATE' },
            { w:'80%', bg:'#a0ff60', t:'STRONG' },
            { w:'100%',bg:'#00ffe0', t:'MAXIMUM' },
        ];
        const l = levels[Math.min(score - 1, 4)] || levels[0];
        const fill  = document.getElementById('strength-fill');
        const label = document.getElementById('strength-text');
        fill.style.width = l.w;
        fill.style.background = l.bg;
        fill.style.boxShadow = `0 0 8px ${l.bg}`;
        label.textContent = l.t;
        label.style.color = l.bg;
    }

    function copyPw() {
        const out = document.getElementById('pw-output');
        if (!out.classList.contains('empty')) {
            navigator.clipboard.writeText(out.textContent);
            const btn = document.getElementById('copy-btn');
            btn.textContent = 'COPIED';
            btn.style.color = '#ffcc00';
            btn.style.borderColor = 'rgba(255,204,0,0.4)';
            setTimeout(() => {
                btn.textContent = 'COPY';
                btn.style.color = '';
                btn.style.borderColor = '';
            }, 1500);
        }
    }
</script>

</body>
</html>

