<%@ page language="java" contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Employee Registration — Dashboard</title>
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
            overflow: hidden; position: relative; padding: 40px 16px;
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
            width: 400px; height: 400px;
            background: radial-gradient(circle, rgba(0,255,224,0.1), transparent 70%);
            top: -100px; left: -80px;
            animation: drift1 14s ease-in-out infinite alternate;
        }
        .blob-2 {
            width: 340px; height: 340px;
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
            max-width: 520px; width: 100%;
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

        .card-body { padding: 36px 40px 32px; }

        /* heading */
        h1 {
            font-family: var(--display); font-size: 44px; line-height: 0.95;
            letter-spacing: 2px; color: #fff;
            text-shadow: 0 0 30px rgba(0,255,224,0.12);
            margin-bottom: 8px; text-align: center;
            opacity: 0; animation: slideUp 0.6s 0.15s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        h1 .hl { color: var(--neon-a); text-shadow: 0 0 20px var(--neon-a), 0 0 60px rgba(0,255,224,0.25); }

        .sub {
            font-size: 13px; color: var(--muted); font-weight: 300;
            text-align: center; margin-bottom: 28px; line-height: 1.6;
            opacity: 0; animation: slideUp 0.6s 0.22s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        /* ── Table fields ── */
        table { width: 100%; border-collapse: separate; border-spacing: 0; }

        tr { margin-bottom: 14px; }
        td { padding-bottom: 12px; }

        /* label cell */
        td:first-child {
            font-family: var(--mono); font-size: 10px; letter-spacing: 0.15em;
            text-transform: uppercase; color: var(--neon-a);
            padding-bottom: 8px; opacity: 0.7;
        }
        td:first-child::before { content: '// '; color: var(--muted); }

        /* staggered row animations */
        tr:nth-child(1) { opacity:0; animation: slideUp 0.55s 0.28s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }
        tr:nth-child(2) { opacity:0; animation: slideUp 0.55s 0.34s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }
        tr:nth-child(3) { opacity:0; animation: slideUp 0.55s 0.40s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }
        tr:nth-child(4) { opacity:0; animation: slideUp 0.55s 0.46s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }
        tr:nth-child(5) { opacity:0; animation: slideUp 0.55s 0.52s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }
        tr:nth-child(6) { opacity:0; animation: slideUp 0.55s 0.58s cubic-bezier(0.16,1,0.3,1) both; animation-fill-mode: forwards; }

        /* input accent bar */
        .input-wrap { position: relative; }
        .input-wrap::before {
            content: '';
            position: absolute; left: 0; top: 0; bottom: 0; width: 2px;
            background: var(--muted); border-radius: 2px;
            transition: background 0.25s, box-shadow 0.25s;
        }
        .input-wrap:focus-within::before {
            background: var(--neon-a); box-shadow: 0 0 8px var(--neon-a);
        }

        input[type="text"],
        input[type="email"],
        input[type="number"] {
            width: 100%;
            background: rgba(0,255,224,0.03);
            border: 1px solid rgba(0,255,224,0.1);
            border-left: none;
            border-radius: 0 3px 3px 0;
            padding: 12px 14px 12px 18px;
            font-size: 13px; font-family: var(--mono);
            color: var(--text); outline: none;
            transition: border-color 0.25s, background 0.25s, box-shadow 0.25s;
            caret-color: var(--neon-a); letter-spacing: 0.05em;
        }
        input::placeholder { color: var(--muted); font-size: 11px; }
        input:hover { border-color: rgba(0,255,224,0.2); background: rgba(0,255,224,0.05); }
        input:focus {
            border-color: rgba(0,255,224,0.42); background: rgba(0,255,224,0.06);
            box-shadow: 0 0 0 3px rgba(0,255,224,0.05);
        }

        /* button row */
        .btn-row { display: flex; gap: 10px; padding-top: 8px; }

        input[type="submit"],
        input[type="reset"] {
            flex: 1; border: none; outline: none;
            border-radius: 3px; padding: 12px 0;
            font-family: var(--mono); font-size: 12px; letter-spacing: 0.12em;
            text-transform: uppercase; cursor: pointer;
            transition: all 0.2s ease; position: relative; overflow: hidden;
        }
        input[type="submit"]::after,
        input[type="reset"]::after {
            content: '';
            position: absolute; top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
            transition: left 0.4s ease;
        }
        input[type="submit"]:hover::after,
        input[type="reset"]:hover::after { left: 100%; }

        input[type="submit"] {
            background: rgba(0,255,224,0.08); color: var(--neon-a);
            border: 1px solid rgba(0,255,224,0.35);
            box-shadow: 0 0 16px rgba(0,255,224,0.1), inset 0 0 12px rgba(0,255,224,0.04);
        }
        input[type="submit"]:hover {
            background: rgba(0,255,224,0.14); border-color: var(--neon-a);
            box-shadow: 0 0 28px rgba(0,255,224,0.25); transform: translateY(-2px);
        }
        input[type="submit"]:active { transform: translateY(0); }

        input[type="reset"] {
            background: rgba(255,45,107,0.05); color: rgba(255,45,107,0.6);
            border: 1px solid rgba(255,45,107,0.15);
        }
        input[type="reset"]:hover {
            background: rgba(255,45,107,0.1); color: var(--neon-b);
            border-color: rgba(255,45,107,0.4);
            box-shadow: 0 0 16px rgba(255,45,107,0.12); transform: translateY(-2px);
        }

        /* links */
        .links {
            display: flex; justify-content: space-between; margin-top: 22px;
            opacity: 0; animation: slideUp 0.55s 0.64s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .links a {
            font-family: var(--mono); font-size: 11px; letter-spacing: 0.08em;
            color: var(--muted); text-decoration: none; transition: color 0.2s; position: relative;
        }
        .links a::after {
            content: ''; position: absolute; left: 0; bottom: -2px;
            width: 0; height: 1px;
            background: var(--neon-a); box-shadow: 0 0 6px var(--neon-a);
            transition: width 0.25s;
        }
        .links a:hover { color: var(--neon-a); }
        .links a:hover::after { width: 100%; }

        @keyframes slideUp {
            from { opacity:0; transform:translateY(16px); }
            to   { opacity:1; transform:translateY(0); }
        }

        @media (max-width: 520px) { .card-body { padding: 24px; } }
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
        <span>emp.register &nbsp;—&nbsp; new entity init</span>
    </div>

    <div class="card-body">
        <h1>EMP <span class="hl">REGISTRATION</span></h1>
        <p class="sub">Register a new employee into the system.</p>

        <form action="addemp" method="post">
            <table>
                <tr>
                    <td>Emp ID</td>
                    <td><div class="input-wrap"><input type="text" name="empId" placeholder="e.g. 1001"></div></td>
                </tr>
                <tr>
                    <td>Name</td>
                    <td><div class="input-wrap"><input type="text" name="empName" placeholder="full name..."></div></td>
                </tr>
                <tr>
                    <td>Email Id</td>
                    <td><div class="input-wrap"><input type="email" name="empEmail" placeholder="name@example.com"></div></td>
                </tr>
                <tr>
                    <td>Contact No</td>
                    <td><div class="input-wrap"><input type="number" name="empContactNo" placeholder="10 digit contact number"></div></td>
                </tr>
                <tr>
                    <td>City</td>
                    <td><div class="input-wrap"><input type="text" name="empCity" placeholder="city..."></div></td>
                </tr>
                <tr>
                    <td colspan="2" style="padding-top:8px;">
                        <div class="btn-row">
                            <input type="submit" value="[ REGISTER EMPLOYEE ]">
                            <input type="reset" value="[ RESET ]">
                        </div>
                    </td>
                </tr>
            </table>
        </form>

        <div class="links">
            <a href="/allemp">← Back to Home</a>
            <a href="login.jsp">→ Sign In</a>
        </div>
    </div>
</div>

<script>
    function tick() {
        const now = new Date();
        const t = now.toTimeString().split(' ')[0];
        const d = now.toLocaleDateString('en-GB').replace(/\//g, '.');
        document.getElementById('clock').textContent = d + ' · ' + t;
    }
    tick(); setInterval(tick, 1000);
</script>

</body>
</html>

