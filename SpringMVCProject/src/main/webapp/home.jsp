<%@ page language="java"
         import="java.util.List,com.example.springmvcproject.entity.Employee"
         contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home — Dashboard</title>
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
            background: var(--bg);
            font-family: var(--body);
            color: var(--text);
            position: relative;
            padding: 60px 24px 64px;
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
        .blob-3 {
            width: 280px; height: 280px;
            background: radial-gradient(circle, rgba(180,0,255,0.07), transparent 70%);
            top: 50%; left: 60%;
            animation: drift3 20s ease-in-out infinite alternate;
        }
        @keyframes drift1 { to { transform: translate(40px, 50px); } }
        @keyframes drift2 { to { transform: translate(-30px, -40px); } }
        @keyframes drift3 { to { transform: translate(-60px, 30px); } }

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
            max-width: 1100px; margin: 0 auto; width: 100%;
            background: rgba(12,12,20,0.88);
            border: 1px solid rgba(0,255,224,0.13);
            border-radius: 4px;
            backdrop-filter: blur(20px);
            box-shadow:
                    0 0 0 1px rgba(0,255,224,0.04),
                    0 40px 100px rgba(0,0,0,0.7),
                    inset 0 1px 0 rgba(0,255,224,0.06);
            animation: cardIn 0.8s cubic-bezier(0.16,1,0.3,1) both;
            overflow: hidden;
        }
        @keyframes cardIn {
            from { opacity:0; transform:translateY(24px) scale(0.98); }
            to   { opacity:1; transform:translateY(0) scale(1); }
        }

        /* card topbar */
        .card-topbar {
            height: 36px;
            background: rgba(0,255,224,0.04);
            border-bottom: 1px solid rgba(0,255,224,0.1);
            display: flex; align-items: center; gap: 8px; padding: 0 16px;
        }
        .dot { width: 8px; height: 8px; border-radius: 50%; }
        .dot-r { background: var(--neon-b); box-shadow: 0 0 6px var(--neon-b); }
        .dot-y { background: #ffcc00;       box-shadow: 0 0 6px #ffcc00; }
        .dot-g { background: var(--neon-a); box-shadow: 0 0 6px var(--neon-a); }
        .card-topbar span { margin-left: auto; font-family: var(--mono); font-size: 10px; color: var(--muted); }

        .card-body { padding: 44px 48px 40px; text-align: center; }

        /* heading */
        .greeting {
            font-family: var(--mono); font-size: 10px; letter-spacing: 0.2em;
            text-transform: uppercase; color: var(--neon-b); margin-bottom: 8px;
            opacity: 0; animation: slideUp 0.6s 0.1s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        h1 {
            font-family: var(--display); font-size: 52px; line-height: 0.95;
            letter-spacing: 2px; color: #fff;
            text-shadow: 0 0 30px rgba(0,255,224,0.12);
            margin-bottom: 10px;
            opacity: 0; animation: slideUp 0.6s 0.18s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        h1 span {
            color: var(--neon-a);
            text-shadow: 0 0 20px var(--neon-a), 0 0 60px rgba(0,255,224,0.25);
        }
        .sub {
            font-size: 13px; color: var(--muted); font-weight: 300; line-height: 1.6;
            opacity: 0; animation: slideUp 0.6s 0.25s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        /* divider */
        .divider {
            height: 1px;
            background: linear-gradient(90deg, transparent, rgba(0,255,224,0.12), transparent);
            margin: 32px 0;
            opacity: 0; animation: slideUp 0.6s 0.3s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        /* ── Add employee button ── */
        .add-emp-btn {
            display: inline-block;
            margin: 0 auto 24px;
            padding: 11px 22px;
            border-radius: 3px;
            background: rgba(0,255,224,0.08);
            color: var(--neon-a);
            text-decoration: none;
            font-family: var(--mono); font-size: 12px; letter-spacing: 0.12em;
            text-transform: uppercase;
            border: 1px solid rgba(0,255,224,0.35);
            box-shadow: 0 0 16px rgba(0,255,224,0.1), inset 0 0 12px rgba(0,255,224,0.04);
            transition: all 0.22s ease; position: relative; overflow: hidden;
            opacity: 0; animation: slideUp 0.6s 0.34s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .add-emp-btn::after {
            content: '';
            position: absolute; top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0,255,224,0.1), transparent);
            transition: left 0.4s ease;
        }
        .add-emp-btn:hover::after { left: 100%; }
        .add-emp-btn:hover {
            background: rgba(0,255,224,0.14);
            border-color: var(--neon-a);
            box-shadow: 0 0 28px rgba(0,255,224,0.22);
            transform: translateY(-2px);
        }
        .add-emp-btn:active { transform: translateY(0); }

        /* ── Table section ── */
        .table-section {
            text-align: left;
            opacity: 0; animation: slideUp 0.6s 0.4s cubic-bezier(0.16,1,0.3,1) forwards;
        }

        .table-top {
            display: flex; align-items: center; justify-content: space-between;
            margin-bottom: 16px;
        }
        .table-title {
            font-family: var(--display); font-size: 26px; letter-spacing: 2px; color: #fff;
        }
        .table-badge {
            font-family: var(--mono); font-size: 10px; letter-spacing: 0.12em;
            text-transform: uppercase; color: var(--neon-a);
            background: rgba(0,255,224,0.06);
            border: 1px solid rgba(0,255,224,0.2);
            padding: 5px 14px; border-radius: 3px;
            display: inline-flex; align-items: center; gap: 7px;
        }
        .table-badge::before {
            content: '';
            display: inline-block; width: 6px; height: 6px;
            border-radius: 50%; background: var(--neon-a);
            box-shadow: 0 0 6px var(--neon-a);
            animation: pulse 2s ease-in-out infinite;
        }

        /* table wrapper */
        .table-wrapper {
            width: 100%; overflow-x: auto;
            border: 1px solid rgba(0,255,224,0.12);
            border-radius: 3px;
            background: rgba(0,255,224,0.02);
        }

        /* scan line */
        .scan-line {
            height: 2px; overflow: hidden; background: rgba(0,255,224,0.04);
        }
        .scan-line::after {
            content: ''; display: block; height: 100%; width: 30%;
            background: linear-gradient(90deg, transparent, var(--neon-a), transparent);
            animation: scanBar 2.8s ease-in-out infinite;
        }
        @keyframes scanBar { 0% { margin-left: -30%; } 100% { margin-left: 130%; } }

        .emp-table { width: 100%; border-collapse: collapse; table-layout: fixed; }
        .emp-table colgroup col:nth-child(1) { width: 6%; }
        .emp-table colgroup col:nth-child(2) { width: 10%; }
        .emp-table colgroup col:nth-child(3) { width: 20%; }
        .emp-table colgroup col:nth-child(4) { width: 32%; }
        .emp-table colgroup col:nth-child(5) { width: 16%; }
        .emp-table colgroup col:nth-child(6) { width: 16%; }

        /* thead */
        .emp-table thead { background: rgba(0,255,224,0.04); }
        .emp-table th {
            padding: 14px 18px; text-align: left;
            font-family: var(--mono); font-size: 10px; font-weight: 400;
            letter-spacing: 0.18em; text-transform: uppercase;
            color: var(--neon-a);
            border-bottom: 1px solid rgba(0,255,224,0.1);
            position: relative;
        }
        .emp-table th::before { content: '// '; color: var(--muted); font-size: 9px; }
        .emp-table th:not(:last-child)::after {
            content: '';
            position: absolute; right: 0; top: 25%; bottom: 25%;
            width: 1px; background: rgba(0,255,224,0.07);
        }

        /* rows */
        .emp-table tbody tr {
            border-bottom: 1px solid rgba(0,255,224,0.05);
            transition: background 0.18s, box-shadow 0.18s;
            animation: rowIn 0.4s both;
        }
        .emp-table tbody tr:nth-child(1)  { animation-delay: 0.44s; }
        .emp-table tbody tr:nth-child(2)  { animation-delay: 0.48s; }
        .emp-table tbody tr:nth-child(3)  { animation-delay: 0.52s; }
        .emp-table tbody tr:nth-child(4)  { animation-delay: 0.56s; }
        .emp-table tbody tr:nth-child(5)  { animation-delay: 0.60s; }
        .emp-table tbody tr:nth-child(6)  { animation-delay: 0.64s; }
        .emp-table tbody tr:nth-child(7)  { animation-delay: 0.68s; }
        .emp-table tbody tr:nth-child(8)  { animation-delay: 0.72s; }
        .emp-table tbody tr:nth-child(9)  { animation-delay: 0.76s; }
        .emp-table tbody tr:nth-child(10) { animation-delay: 0.80s; }
        @keyframes rowIn {
            from { opacity:0; transform: translateX(-10px); }
            to   { opacity:1; transform: translateX(0); }
        }

        .emp-table tbody tr:last-child { border-bottom: none; }
        .emp-table tbody tr:hover {
            background: rgba(0,255,224,0.04);
            box-shadow: inset 3px 0 0 var(--neon-a);
        }
        .emp-table tbody tr:nth-child(even) { background: rgba(255,255,255,0.01); }
        .emp-table tbody tr:nth-child(even):hover { background: rgba(0,255,224,0.04); }

        /* cells */
        .emp-table td {
            padding: 13px 18px; font-family: var(--mono); font-size: 12px; letter-spacing: 0.04em;
            color: rgba(216,222,255,0.65); vertical-align: middle;
            overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
        }
        .emp-table td:first-child { color: var(--muted); font-size: 11px; }

        /* EmpId pill */
        .empid-pill {
            display: inline-block;
            background: rgba(0,255,224,0.07); color: var(--neon-a);
            border: 1px solid rgba(0,255,224,0.2);
            border-radius: 3px; padding: 3px 10px;
            font-size: 11px; letter-spacing: 0.1em;
        }

        /* Name with avatar */
        .emp-table td:nth-child(3) { color: var(--text); }
        .name-wrap { display: flex; align-items: center; gap: 10px; }
        .avatar-dot {
            width: 28px; height: 28px; border-radius: 3px; flex-shrink: 0;
            display: flex; align-items: center; justify-content: center;
            font-size: 11px; font-weight: 600; color: var(--bg); text-transform: uppercase;
            background: linear-gradient(135deg, var(--neon-a), var(--neon-c));
        }
        .name-text { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; }

        /* Email */
        .emp-table td:nth-child(4) { color: rgba(180,0,255,0.75); font-size: 12px; }

        /* Contact */
        .emp-table td:nth-child(5) { color: rgba(255,204,0,0.65); font-size: 12px; }

        /* City chip */
        .emp-table td:nth-child(6) { font-size: 12px; }
        .city-chip {
            display: inline-flex; align-items: center; gap: 5px;
            background: rgba(0,255,224,0.06); color: var(--neon-a);
            border: 1px solid rgba(0,255,224,0.18);
            border-radius: 3px; padding: 3px 10px;
            font-size: 11px; letter-spacing: 0.06em;
        }
        .city-chip::before {
            content: ''; width: 5px; height: 5px;
            border-radius: 50%; background: var(--neon-a);
            box-shadow: 0 0 5px var(--neon-a); flex-shrink: 0;
        }

        .emp-table .no-data {
            text-align: center; padding: 48px;
            color: var(--muted); font-size: 12px; letter-spacing: 0.15em;
        }

        /* ── Nav links ── */
        .nav-links {
            display: flex; justify-content: center; gap: 10px;
            opacity: 0; animation: slideUp 0.6s 0.5s cubic-bezier(0.16,1,0.3,1) forwards;
        }
        .nav-links a {
            position: relative;
            display: flex; align-items: center; justify-content: center; gap: 7px;
            padding: 10px 18px; border-radius: 3px;
            font-family: var(--mono); font-size: 12px; letter-spacing: 0.08em;
            text-decoration: none;
            border: 1px solid rgba(0,255,224,0.12);
            color: rgba(255,255,255,0.4);
            background: rgba(0,255,224,0.03);
            transition: all 0.2s ease; overflow: hidden;
        }
        .nav-links a::before {
            content: '';
            position: absolute; top: 0; left: -100%; width: 100%; height: 100%;
            background: linear-gradient(90deg, transparent, rgba(0,255,224,0.08), transparent);
            transition: left 0.4s ease;
        }
        .nav-links a:hover::before { left: 100%; }
        .nav-links a:hover {
            border-color: rgba(0,255,224,0.4); color: var(--neon-a);
            background: rgba(0,255,224,0.06);
            box-shadow: 0 0 16px rgba(0,255,224,0.1);
            transform: translateY(-2px);
        }
        .nav-links a.logout {
            border-color: rgba(255,45,107,0.15); background: rgba(255,45,107,0.03);
        }
        .nav-links a.logout:hover {
            border-color: rgba(255,45,107,0.5); color: var(--neon-b);
            background: rgba(255,45,107,0.07);
            box-shadow: 0 0 16px rgba(255,45,107,0.12);
        }

        @keyframes slideUp {
            from { opacity:0; transform:translateY(16px); }
            to   { opacity:1; transform:translateY(0); }
        }

        @media (max-width: 900px) {
            .card-body { padding: 28px 24px; }
            .emp-table colgroup col:nth-child(3) { width: 28%; }
            .emp-table colgroup col:nth-child(4) { width: 36%; }
        }
        @media (max-width: 600px) {
            .card-body { padding: 20px 16px; }
            .emp-table th, .emp-table td { padding: 10px 10px; font-size: 11px; }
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
<div class="blob blob-3"></div>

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
        <span>dashboard.home &nbsp;—&nbsp; authenticated</span>
    </div>

    <div class="card-body">
        <p class="greeting">// dashboard.exec</p>
        <h1>Welcome to <span>Home</span> Page!</h1>
        <p class="sub">Identity confirmed. You're inside the system. Choose your next operation from the command panel below.</p>

        <div class="divider"></div>

        <a href="addemp" class="add-emp-btn">⊕ &nbsp;Add a new Employee</a>

        <div class="table-section">
            <div class="table-top">
                <span class="table-title">ALL EMPLOYEES</span>
                <span class="table-badge">Directory</span>
            </div>

            <%
                List<Employee> employees = (List<Employee>) request.getAttribute("emplist");
            %>

            <div class="table-wrapper">
                <div class="scan-line"></div>
                <table class="emp-table">
                    <colgroup>
                        <col /><col /><col /><col /><col /><col />
                    </colgroup>
                    <thead>
                    <tr>
                        <th>Id</th>
                        <th>EmpId</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Contact No</th>
                        <th>City</th>
                    </tr>
                    </thead>
                    <tbody>
                    <% if (employees != null && !employees.isEmpty()) {
                        for (Employee emp : employees) { %>
                    <tr>
                        <td><%= emp.getId() %></td>
                        <td><span class="empid-pill"><%= emp.getEmpId() %></span></td>
                        <td title="<%= emp.getEmpName() %>">
                            <div class="name-wrap">
                                <div class="avatar-dot"><%= emp.getEmpName().substring(0,1) %></div>
                                <span class="name-text"><%= emp.getEmpName() %></span>
                            </div>
                        </td>
                        <td title="<%= emp.getEmpEmail() %>"><%= emp.getEmpEmail() %></td>
                        <td><%= emp.getEmpContactNo() %></td>
                        <td><span class="city-chip"><%= emp.getEmpCity() %></span></td>
                    </tr>
                    <% }
                    } else { %>
                    <tr>
                        <td class="no-data" colspan="6">[ NO RECORDS FOUND IN REGISTRY ]</td>
                    </tr>
                    <% } %>
                    </tbody>
                </table>
            </div>
        </div>

        <div class="divider"></div>

        <div class="nav-links">
            <a href="#">◈ &nbsp;Profile</a>
            <a href="#">◎ &nbsp;Settings</a>
            <a href="login.jsp" class="logout">⏻ &nbsp;Logout</a>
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


