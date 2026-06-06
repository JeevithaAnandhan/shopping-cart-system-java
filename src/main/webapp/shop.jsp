<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.shoppingcart.db.DBConnection" %>


<%
    /* ── Session guard ── */
    String username = (String) session.getAttribute("userName");
    if (username == null) {
    	response.sendRedirect("login.jsp");
        return;
    }

    /* ── Cart count from session ── */
    Integer cartCount = (Integer) session.getAttribute("cartCount");
    if (cartCount == null) cartCount = 0;

    /* ── Context path (e.g. /ShoppingCartSystem) ── */
    String ctx = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>NexaStore — Premium Tech Shop</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Syne:wght@400;600;700;800&family=DM+Sans:ital,opsz,wght@0,9..40,300;0,9..40,400;0,9..40,500;1,9..40,300&display=swap" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/remixicon@4.2.0/fonts/remixicon.css" rel="stylesheet" />

    <style>
        :root {
            --bg-base:        #080b12;
            --bg-surface:     #0d1117;
            --bg-card:        rgba(255,255,255,0.045);
            --bg-card-hover:  rgba(255,255,255,0.08);
            --glass-border:   rgba(255,255,255,0.09);
            --glass-border-h: rgba(255,255,255,0.18);
            --accent:         #6c63ff;
            --accent-glow:    rgba(108,99,255,0.45);
            --accent-2:       #00d4aa;
            --accent-3:       #ff6b6b;
            --gold:           #f5c842;
            --text-primary:   #f0f2f8;
            --text-secondary: #8b92a8;
            --text-muted:     #4a5068;
            --radius-sm:   8px;
            --radius-md:   14px;
            --radius-lg:   22px;
            --radius-xl:   32px;
            --shadow-card: 0 8px 32px rgba(0,0,0,0.45), 0 1px 0 rgba(255,255,255,0.04) inset;
            --shadow-glow: 0 0 40px var(--accent-glow);
            --nav-h: 68px;
            --font-display: 'Syne', sans-serif;
            --font-body:    'DM Sans', sans-serif;
            --transition: all 0.28s cubic-bezier(0.4, 0, 0.2, 1);
        }

        *, *::before, *::after { box-sizing: border-box; margin: 0; padding: 0; }
        html { scroll-behavior: smooth; }

        body {
            font-family: var(--font-body);
            background: var(--bg-base);
            color: var(--text-primary);
            min-height: 100vh;
            overflow-x: hidden;
        }

        body::before {
            content: '';
            position: fixed;
            inset: 0;
            background:
                radial-gradient(ellipse 80% 60% at 10% 0%,   rgba(108,99,255,0.12) 0%, transparent 60%),
                radial-gradient(ellipse 60% 50% at 90% 100%, rgba(0,212,170,0.08)  0%, transparent 55%),
                radial-gradient(ellipse 50% 40% at 50% 50%,  rgba(255,107,107,0.04) 0%, transparent 65%);
            pointer-events: none;
            z-index: 0;
        }

        a { text-decoration: none; color: inherit; }
        img { display: block; max-width: 100%; }

        ::-webkit-scrollbar { width: 6px; }
        ::-webkit-scrollbar-track { background: var(--bg-base); }
        ::-webkit-scrollbar-thumb { background: #2a2f45; border-radius: 99px; }

        /* ── NAVBAR ── */
        .navbar {
            position: fixed;
            top: 0; left: 0; right: 0;
            height: var(--nav-h);
            z-index: 1000;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            padding: 0 28px;
            background: rgba(8, 11, 18, 0.75);
            backdrop-filter: blur(20px) saturate(180%);
            -webkit-backdrop-filter: blur(20px) saturate(180%);
            border-bottom: 1px solid var(--glass-border);
        }

        .nav-logo {
            display: flex;
            align-items: center;
            gap: 10px;
            font-family: var(--font-display);
            font-size: 1.35rem;
            font-weight: 800;
            letter-spacing: -0.5px;
            white-space: nowrap;
            flex-shrink: 0;
        }
        .nav-logo .logo-icon {
            width: 36px; height: 36px;
            background: linear-gradient(135deg, var(--accent), var(--accent-2));
            border-radius: 10px;
            display: grid;
            place-items: center;
            font-size: 1rem;
            color: #fff;
            box-shadow: 0 4px 14px var(--accent-glow);
        }
        .nav-logo span.brand { color: var(--text-primary); }
        .nav-logo span.dot   { color: var(--accent); }

        .nav-search {
            flex: 1;
            max-width: 420px;
            position: relative;
        }
        .nav-search input {
            width: 100%;
            height: 40px;
            background: rgba(255,255,255,0.055);
            border: 1px solid var(--glass-border);
            border-radius: 99px;
            padding: 0 42px 0 18px;
            font-family: var(--font-body);
            font-size: 0.875rem;
            color: var(--text-primary);
            outline: none;
            transition: var(--transition);
        }
        .nav-search input::placeholder { color: var(--text-muted); }
        .nav-search input:focus {
            background: rgba(255,255,255,0.09);
            border-color: var(--accent);
            box-shadow: 0 0 0 3px rgba(108,99,255,0.18);
        }
        .nav-search .search-icon {
            position: absolute;
            right: 14px; top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: 1rem;
            pointer-events: none;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 6px;
            flex-shrink: 0;
        }

        .nav-btn {
            position: relative;
            width: 40px; height: 40px;
            border-radius: 12px;
            background: rgba(255,255,255,0.055);
            border: 1px solid var(--glass-border);
            display: grid;
            place-items: center;
            font-size: 1.1rem;
            color: var(--text-secondary);
            cursor: pointer;
            transition: var(--transition);
            text-decoration: none;
        }
        .nav-btn:hover {
            background: rgba(255,255,255,0.1);
            border-color: var(--glass-border-h);
            color: var(--text-primary);
        }

        .cart-badge {
            position: absolute;
            top: -5px; right: -5px;
            min-width: 18px; height: 18px;
            background: linear-gradient(135deg, var(--accent), #a78bfa);
            color: #fff;
            font-size: 0.65rem;
            font-weight: 700;
            border-radius: 99px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0 4px;
            border: 2px solid var(--bg-base);
            font-family: var(--font-display);
        }

        .nav-user {
            display: flex;
            align-items: center;
            gap: 9px;
            padding: 5px 12px 5px 5px;
            border-radius: 99px;
            background: rgba(255,255,255,0.055);
            border: 1px solid var(--glass-border);
            cursor: pointer;
            transition: var(--transition);
            margin-left: 4px;
        }
        .nav-user:hover {
            background: rgba(255,255,255,0.1);
            border-color: var(--glass-border-h);
        }
        .nav-user .avatar {
            width: 30px; height: 30px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--accent), var(--accent-2));
            display: grid;
            place-items: center;
            font-size: 0.8rem;
            font-weight: 700;
            color: #fff;
            font-family: var(--font-display);
            text-transform: uppercase;
        }
        .nav-user .user-name {
            font-size: 0.82rem;
            font-weight: 500;
            color: var(--text-secondary);
            max-width: 90px;
            overflow: hidden;
            text-overflow: ellipsis;
            white-space: nowrap;
        }

        /* ── PAGE WRAPPER ── */
        .page-wrapper {
            position: relative;
            z-index: 1;
            padding-top: var(--nav-h);
        }

        /* ── HERO ── */
        .hero {
            position: relative;
            overflow: hidden;
            margin: 24px 28px 0;
            border-radius: var(--radius-xl);
            min-height: 340px;
            display: flex;
            align-items: center;
            background: linear-gradient(130deg, #10132a 0%, #0e0e1f 50%, #0b1518 100%);
            border: 1px solid var(--glass-border);
            padding: 48px 56px;
        }
        .hero::before {
            content: '';
            position: absolute;
            width: 500px; height: 500px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(108,99,255,0.22) 0%, transparent 70%);
            top: -120px; right: -60px;
            pointer-events: none;
        }
        .hero::after {
            content: '';
            position: absolute;
            width: 300px; height: 300px;
            border-radius: 50%;
            background: radial-gradient(circle, rgba(0,212,170,0.14) 0%, transparent 70%);
            bottom: -80px; right: 35%;
            pointer-events: none;
        }
        .hero-content { position: relative; z-index: 1; max-width: 520px; }
        .hero-eyebrow {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            font-size: 0.72rem;
            font-weight: 600;
            letter-spacing: 0.12em;
            text-transform: uppercase;
            color: var(--accent-2);
            background: rgba(0,212,170,0.1);
            border: 1px solid rgba(0,212,170,0.2);
            border-radius: 99px;
            padding: 4px 12px;
            margin-bottom: 20px;
        }
        .hero-eyebrow i { font-size: 0.9rem; }
        .hero-title {
            font-family: var(--font-display);
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 800;
            line-height: 1.12;
            letter-spacing: -1px;
            margin-bottom: 14px;
            color: var(--text-primary);
        }
        .hero-title .grad {
            background: linear-gradient(90deg, var(--accent) 0%, var(--accent-2) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }
        .hero-sub {
            font-size: 1rem;
            color: var(--text-secondary);
            line-height: 1.65;
            margin-bottom: 28px;
        }
        .hero-cta-row {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }
        .btn-primary {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 12px 26px;
            background: linear-gradient(135deg, var(--accent), #a78bfa);
            border: none;
            border-radius: 12px;
            font-family: var(--font-display);
            font-size: 0.9rem;
            font-weight: 700;
            color: #fff;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: 0 6px 24px rgba(108,99,255,0.4);
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 32px rgba(108,99,255,0.55);
        }
        .btn-primary:active { transform: translateY(0); }
        .hero-stat {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--text-secondary);
            font-size: 0.82rem;
        }
        .hero-stat i { color: var(--gold); font-size: 1rem; }

        /* ── SECTION HEADER ── */
        .section-header {
            padding: 44px 28px 0;
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 14px;
        }
        .section-label {
            font-family: var(--font-display);
            font-size: 1.55rem;
            font-weight: 800;
            letter-spacing: -0.5px;
        }
        .section-label span { color: var(--accent); }
        .section-sub {
            font-size: 0.875rem;
            color: var(--text-muted);
            margin-top: 4px;
        }
        .view-all-link {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            font-size: 0.85rem;
            font-weight: 500;
            color: var(--accent);
            transition: var(--transition);
        }
        .view-all-link:hover { gap: 10px; color: #a78bfa; }

        /* ── PRODUCT GRID ── */
        .product-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
            gap: 20px;
            padding: 28px 28px 60px;
        }

        .product-card {
            position: relative;
            background: var(--bg-card);
            border: 1px solid var(--glass-border);
            border-radius: var(--radius-lg);
            overflow: hidden;
            cursor: pointer;
            transition: var(--transition);
            box-shadow: var(--shadow-card);
            display: flex;
            flex-direction: column;
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
        }
        .product-card:hover {
            background: var(--bg-card-hover);
            border-color: var(--glass-border-h);
            transform: translateY(-6px) scale(1.012);
            box-shadow: 0 20px 50px rgba(0,0,0,0.55), 0 0 0 1px rgba(255,255,255,0.08);
        }

        .card-wish {
            position: absolute;
            top: 12px; right: 12px;
            width: 34px; height: 34px;
            background: rgba(10,10,20,0.6);
            border: 1px solid var(--glass-border);
            border-radius: 50%;
            display: grid;
            place-items: center;
            font-size: 0.9rem;
            color: var(--text-muted);
            cursor: pointer;
            transition: var(--transition);
            z-index: 2;
            backdrop-filter: blur(8px);
        }
        .card-wish:hover { color: var(--accent-3); border-color: var(--accent-3); background: rgba(255,107,107,0.1); }

        .card-badge {
            position: absolute;
            top: 12px; left: 12px;
            font-size: 0.65rem;
            font-weight: 700;
            letter-spacing: 0.06em;
            text-transform: uppercase;
            padding: 4px 9px;
            border-radius: 6px;
            z-index: 2;
            font-family: var(--font-display);
        }
        .badge-new  { background: rgba(108,99,255,0.85); color: #fff; }
        .badge-hot  { background: rgba(255,107,107,0.85); color: #fff; }
        .badge-sale { background: rgba(245,200,66,0.9);   color: #111; }

        .card-img-wrap {
            position: relative;
            height: 200px;
            background: linear-gradient(145deg, rgba(20,22,38,0.9), rgba(14,16,28,0.7));
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }
        .card-img-wrap::after {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(180deg, transparent 50%, rgba(8,11,18,0.6) 100%);
            pointer-events: none;
        }
        .card-img {
            width: 100%;
            height: 100%;
            object-fit: contain;
            padding: 18px;
            transition: transform 0.5s cubic-bezier(0.4,0,0.2,1);
            filter: drop-shadow(0 8px 24px rgba(0,0,0,0.5));
        }
        .product-card:hover .card-img { transform: scale(1.07); }

        .card-img-fallback {
            font-size: 4rem;
            color: var(--text-muted);
            opacity: 0.4;
            display: flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            height: 100%;
        }

        .card-body {
            padding: 18px 18px 20px;
            display: flex;
            flex-direction: column;
            gap: 10px;
            flex: 1;
        }

        .card-category {
            font-size: 0.7rem;
            font-weight: 600;
            letter-spacing: 0.1em;
            text-transform: uppercase;
            color: var(--accent-2);
        }
        .card-name {
            font-family: var(--font-display);
            font-size: 0.98rem;
            font-weight: 700;
            line-height: 1.35;
            color: var(--text-primary);
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }
        .card-desc {
            font-size: 0.78rem;
            color: var(--text-muted);
            line-height: 1.5;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .card-rating { display: flex; align-items: center; gap: 5px; }
        .stars { display: flex; gap: 2px; }
        .stars i { font-size: 0.7rem; color: var(--gold); }
        .rating-count { font-size: 0.72rem; color: var(--text-muted); }

        .card-price-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-top: auto;
        }
        .card-price {
            font-family: var(--font-display);
            font-size: 1.3rem;
            font-weight: 800;
            color: var(--text-primary);
        }
        .card-price .currency {
            font-size: 0.8rem;
            font-weight: 500;
            color: var(--text-secondary);
            vertical-align: super;
            margin-right: 1px;
        }
        .stock-badge {
            font-size: 0.68rem;
            font-weight: 600;
            padding: 3px 8px;
            border-radius: 6px;
        }
        .in-stock  { background: rgba(0,212,170,0.12);  color: var(--accent-2); border: 1px solid rgba(0,212,170,0.2); }
        .out-stock { background: rgba(255,107,107,0.12); color: var(--accent-3); border: 1px solid rgba(255,107,107,0.2); }

        .btn-atc {
            width: 100%;
            padding: 12px;
            margin-top: 4px;
            background: rgba(108,99,255,0.12);
            border: 1px solid rgba(108,99,255,0.28);
            border-radius: var(--radius-md);
            font-family: var(--font-display);
            font-size: 0.88rem;
            font-weight: 700;
            color: var(--accent);
            cursor: pointer;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            letter-spacing: 0.02em;
            position: relative;
            overflow: hidden;
        }
        .btn-atc::before {
            content: '';
            position: absolute;
            inset: 0;
            background: linear-gradient(135deg, var(--accent), #a78bfa);
            opacity: 0;
            transition: opacity 0.28s ease;
        }
        .btn-atc:hover::before  { opacity: 1; }
        .btn-atc:hover          { color: #fff; border-color: transparent; box-shadow: 0 6px 22px rgba(108,99,255,0.45); transform: translateY(-1px); }
        .btn-atc:active         { transform: translateY(0); }
        .btn-atc span, .btn-atc i { position: relative; z-index: 1; }
        .btn-atc:disabled       { opacity: 0.4; cursor: not-allowed; pointer-events: none; }
        .btn-atc.added::before  { opacity: 1; }
        .btn-atc.added          { color: #fff; border-color: transparent; box-shadow: 0 0 0 3px rgba(108,99,255,0.4); }

        /* ── EMPTY STATE ── */
        .empty-state {
            grid-column: 1 / -1;
            text-align: center;
            padding: 80px 20px;
        }
        .empty-state i { font-size: 3.5rem; color: var(--text-muted); display: block; margin-bottom: 16px; }
        .empty-state h3 { font-family: var(--font-display); font-size: 1.2rem; color: var(--text-secondary); margin-bottom: 8px; }
        .empty-state p  { font-size: 0.875rem; color: var(--text-muted); }

        /* ── TOAST ── */
        #toast {
            position: fixed;
            bottom: 28px; right: 28px;
            padding: 14px 20px;
            background: rgba(15,18,30,0.95);
            border: 1px solid var(--glass-border-h);
            border-radius: var(--radius-md);
            backdrop-filter: blur(20px);
            color: var(--text-primary);
            font-size: 0.875rem;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 10px;
            z-index: 9999;
            transform: translateY(80px);
            opacity: 0;
            transition: transform 0.4s cubic-bezier(0.34,1.56,0.64,1), opacity 0.3s ease;
            box-shadow: 0 8px 32px rgba(0,0,0,0.6);
            pointer-events: none;
            max-width: 320px;
        }
        #toast.show           { transform: translateY(0); opacity: 1; }
        #toast .toast-icon    { font-size: 1.1rem; }
        #toast.success .toast-icon { color: var(--accent-2); }
        #toast.error   .toast-icon { color: var(--accent-3); }

        /* ── FOOTER ── */
        .footer-strip {
            border-top: 1px solid var(--glass-border);
            padding: 20px 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 12px;
            position: relative;
            z-index: 1;
        }
        .footer-strip p       { font-size: 0.78rem; color: var(--text-muted); }
        .footer-strip p span  { color: var(--accent); }

        /* ── RESPONSIVE ── */
        @media (max-width: 768px) {
            .navbar         { padding: 0 16px; gap: 10px; }
            .nav-search     { max-width: 180px; }
            .nav-user .user-name { display: none; }
            .hero           { margin: 16px 16px 0; padding: 36px 28px; min-height: 260px; }
            .hero-title     { font-size: 1.75rem; }
            .section-header { padding: 32px 16px 0; }
            .product-grid   { padding: 20px 16px 48px; gap: 14px; grid-template-columns: repeat(auto-fill, minmax(160px, 1fr)); }
            .card-img-wrap  { height: 150px; }
            .card-price     { font-size: 1.1rem; }
        }
        @media (max-width: 420px) {
            .nav-search   { display: none; }
            .product-grid { grid-template-columns: 1fr 1fr; }
        }
    </style>
</head>
<body>

<!-- ══ NAVBAR ══ -->
<nav class="navbar">
    <a href="home.jsp" class="nav-logo">
        <div class="logo-icon"><i class="ri-flashlight-fill"></i></div>
        <span class="brand">Nexa<span class="dot">Store</span></span>
    </a>

    <div class="nav-search">
        <input type="text" id="searchInput" placeholder="Search products…" autocomplete="off" />
        <i class="ri-search-line search-icon"></i>
    </div>

    <div class="nav-right">
        <a href="#" class="nav-btn" title="Wishlist">
            <i class="ri-heart-line"></i>
        </a>
        <a href="cart.jsp" class="nav-btn" title="Cart">
            <i class="ri-shopping-bag-3-line"></i>
            <span class="cart-badge" id="cartBadge"><%= cartCount %></span>
        </a>
        <div class="nav-user">
            <div class="avatar"><%= username.charAt(0) %></div>
            <span class="user-name"><%= username %></span>
        </div>
<a href="logout" class="nav-btn" title="Logout">            <i class="ri-logout-box-r-line"></i>
        </a>
    </div>
</nav>

<div class="page-wrapper">

    <!-- ══ HERO ══ -->
    <section class="hero">
        <div class="hero-content">
            <div class="hero-eyebrow">
                <i class="ri-sparkling-2-fill"></i>
                New Arrivals — Summer 2025
            </div>
            <h1 class="hero-title">
                Next-Gen Tech,<br/>
                <span class="grad">Premium Prices.</span>
            </h1>
            <p class="hero-sub">
                Discover the latest smartphones, laptops, wearables &amp; audio gear —
                curated for enthusiasts who demand the best.
            </p>
            <div class="hero-cta-row">
                <button class="btn-primary"
                    onclick="document.getElementById('products').scrollIntoView({behavior:'smooth'})">
                    <i class="ri-arrow-down-line"></i> Shop Now
                </button>
                <div class="hero-stat">
                    <i class="ri-star-fill"></i>
                    <span>4.9 · 12,400+ happy customers</span>
                </div>
            </div>
        </div>
    </section>

    <!-- ══ PRODUCTS ══ -->
    <div id="products">
        <div class="section-header">
            <div>
                <div class="section-label">Featured <span>Products</span></div>
                <div class="section-sub">All prices inclusive of GST. Free shipping above ₹999.</div>
            </div>
            <a href="#" class="view-all-link">View all <i class="ri-arrow-right-line"></i></a>
        </div>

        <div class="product-grid" id="productGrid">

<%
/* ════════════════════════════════════════════════════════
   JDBC — Fetch products from MySQL
   ════════════════════════════════════════════════════════ */
Connection conn = null;
PreparedStatement ps   = null;
ResultSet        rs    = null;

/*
 * ── IMAGE MAP ──────────────────────────────────────────
 * Key   : lowercase keyword found inside product_name
 * Value : exact filename in webapp/images/
 *         (must match what you see in File Explorer)
 * ─────────────────────────────────────────────────────── */
java.util.LinkedHashMap<String,String> imgMap = new java.util.LinkedHashMap<>();
imgMap.put("iphone 15", "iphone_15.jpg");
imgMap.put("samsung s24", "samsung_s24.jpg");
imgMap.put("dell laptop", "dell_laptop.jpg");
imgMap.put("boat headphones", "boat_headphones.jpg");
imgMap.put("smart watch", "smart_watch.jpg");

/* ── Cycling arrays for visual variety ── */
String[] badges      = {"badge-new","badge-hot","badge-sale","badge-new",""};
String[] badgeLabels = {"New","Hot","Sale","New",""};
String[] categories  = {"Smartphones","Smartphones","Laptops","Audio","Wearables"};
int[]    ratCounts   = {2840, 1920, 3410, 890, 1560};

int     cardIdx     = 0;
boolean hasProducts = false;

try {
    conn = DBConnection.getConnection();
    ps   = conn.prepareStatement("SELECT * FROM products ORDER BY product_id");
    rs   = ps.executeQuery();

    while (rs.next()) {
        hasProducts = true;

        int    pid   = rs.getInt("product_id");
        String pname = rs.getString("product_name");
        String pdesc = rs.getString("description");
        double price = rs.getDouble("price");
        int    stock = rs.getInt("stock");

        /* ── Resolve image filename ── */
        String imgFile = null;
        String pnLow   = pname.toLowerCase().trim();
        for (java.util.Map.Entry<String,String> entry : imgMap.entrySet()) {
            if (pnLow.contains(entry.getKey())) {
                imgFile = entry.getValue();
                break;
            }
        }
        /*
         * Full src uses request.getContextPath() so it always resolves
         * to /ShoppingCartSystem/images/xxx.jpg regardless of which
         * folder or sub-path the JSP is served from.
         */
        String imgSrc = (imgFile != null)
                        ? ctx + "/images/" + imgFile
                        : null;

        /* ── Badge / category (cycles through arrays) ── */
        int    bi       = cardIdx % badges.length;
        String badge    = badges[bi];
        String bLabel   = badgeLabels[bi];
        String category = (cardIdx < categories.length) ? categories[cardIdx] : "Electronics";
        int    rCount   = ratCounts[bi];

        /* ── Indian-locale price format ── */
        java.text.NumberFormat nf = java.text.NumberFormat.getInstance(new java.util.Locale("en","IN"));
        String priceFormatted = nf.format(price);

        /* ── Stock status ── */
        boolean inStock   = stock > 0;
        String  sLabel    = inStock ? "In Stock" : "Out of Stock";
        String  sBadgeCls = inStock ? "in-stock"  : "out-stock";
%>

            <!-- ══ PRODUCT CARD ══ -->
            <div class="product-card" data-name="<%= pname.toLowerCase() %>">

                <!-- Wishlist -->
                <button class="card-wish" title="Add to wishlist" onclick="toggleWish(this)">
                    <i class="ri-heart-line"></i>
                </button>

                <% if (!bLabel.isEmpty()) { %>
                <span class="card-badge <%= badge %>"><%= bLabel %></span>
                <% } %>

                <!-- Product Image -->
                <div class="card-img-wrap">
                    <% if (imgSrc != null) { %>
                        <%-- src = /ShoppingCartSystem/images/iphone_15.jpg  (absolute, always correct) --%>
                        <img
                            class="card-img"
                            src="<%= imgSrc %>"
                            alt="<%= pname %>"
                            onerror="this.style.display='none'; document.getElementById('fb-<%= pid %>').style.display='flex';"
                        />
                        <div id="fb-<%= pid %>" class="card-img-fallback" style="display:none;">
                            <i class="ri-image-line"></i>
                        </div>
                    <% } else { %>
                        <div class="card-img-fallback">
                            <i class="ri-cpu-line"></i>
                        </div>
                    <% } %>
                </div>

                <!-- Card Body -->
                <div class="card-body">
                    <span class="card-category"><%= category %></span>

                    <div class="card-name"><%= pname %></div>

                    <div class="card-desc">
                        <%= (pdesc != null && !pdesc.isEmpty()) ? pdesc : "Premium quality product from NexaStore." %>
                    </div>

                    <div class="card-rating">
                        <div class="stars">
                            <i class="ri-star-fill"></i><i class="ri-star-fill"></i>
                            <i class="ri-star-fill"></i><i class="ri-star-fill"></i>
                            <i class="ri-star-half-fill"></i>
                        </div>
                        <span class="rating-count">(<%= rCount %> reviews)</span>
                    </div>

                    <div class="card-price-row">
                        <div class="card-price">
                            <span class="currency">₹</span><%= priceFormatted %>
                        </div>
                        <span class="stock-badge <%= sBadgeCls %>"><%= sLabel %></span>
                    </div>

                    <button
                        class="btn-atc"
                        id="btn-<%= pid %>"
                        data-pid="<%= pid %>"
                        data-name="<%= pname %>"
                        <%= !inStock ? "disabled" : "" %>
                        onclick="addToCart(<%= pid %>, '<%= pname.replace("'", "\\'") %>', this)"
                    >
                        <i class="ri-shopping-bag-3-line"></i>
                        <span><%= inStock ? "Add to Cart" : "Out of Stock" %></span>
                    </button>
                </div>
            </div><!-- /product-card -->

<%
        cardIdx++;
    } // end while

    if (!hasProducts) {
%>
            <div class="empty-state">
                <i class="ri-store-3-line"></i>
                <h3>No products found</h3>
                <p>Check back later — we're adding new items soon.</p>
            </div>
<%
    }

} catch (Exception e) {
%>
            <div class="empty-state">
                <i class="ri-error-warning-line"></i>
                <h3>Could not load products</h3>
                <p><%= e.getMessage() %></p>
            </div>
<%
} finally {
    if (rs   != null) try { rs.close();   } catch(Exception ignored){}
    if (ps   != null) try { ps.close();   } catch(Exception ignored){}
    if (conn != null) try { conn.close(); } catch(Exception ignored){}
}
%>

        </div><!-- /product-grid -->
    </div><!-- /products -->

    <!-- ══ FOOTER ══ -->
    <footer class="footer-strip">
        <p>© 2025 <span>NexaStore</span>. All rights reserved.</p>
        <p>Logged in as <span><%= username %></span></p>
    </footer>

</div><!-- /page-wrapper -->

<!-- ══ TOAST ══ -->
<div id="toast">
    <i class="ri-checkbox-circle-fill toast-icon"></i>
    <span id="toastMsg">Item added to cart!</span>
</div>

<script>
/* ── Live search filter ── */
document.getElementById('searchInput').addEventListener('input', function () {
    const q = this.value.toLowerCase().trim();
    document.querySelectorAll('.product-card').forEach(card => {
        card.style.display = (card.getAttribute('data-name') || '').includes(q) ? '' : 'none';
    });
});

/* ── Add to Cart (AJAX) ── */
function addToCart(pid, pname, btn) {
    btn.disabled = true;
    const origHTML = btn.innerHTML;
    btn.innerHTML = '<i class="ri-loader-4-line" style="animation:spin 0.7s linear infinite"></i><span>Adding…</span>';

    fetch('AddToCartServlet', {
        method: 'POST',
        headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: 'product_id=' + encodeURIComponent(pid)
    })
    .then(res => {
        if (res.ok || res.status === 200) {
            btn.innerHTML = '<i class="ri-check-line"></i><span>Added!</span>';
            btn.classList.add('added');
            const badge = document.getElementById('cartBadge');
            badge.textContent = parseInt(badge.textContent || '0', 10) + 1;
            showToast('success', pname + ' added to cart!');
            setTimeout(() => {
                btn.innerHTML = origHTML;
                btn.classList.remove('added');
                btn.disabled = false;
            }, 1800);
        } else {
            throw new Error('Server error ' + res.status);
        }
    })
    .catch(() => {
        showToast('error', 'Could not add item. Please try again.');
        btn.innerHTML = origHTML;
        btn.disabled = false;
    });
}

/* ── Wishlist toggle ── */
function toggleWish(btn) {
    const icon = btn.querySelector('i');
    if (icon.classList.contains('ri-heart-line')) {
        icon.classList.replace('ri-heart-line', 'ri-heart-fill');
        btn.style.color = '#ff6b6b';
    } else {
        icon.classList.replace('ri-heart-fill', 'ri-heart-line');
        btn.style.color = '';
    }
}

/* ── Toast ── */
let toastTimer = null;
function showToast(type, msg) {
    const toast = document.getElementById('toast');
    const icon  = toast.querySelector('.toast-icon');
    document.getElementById('toastMsg').textContent = msg;
    toast.className = 'show ' + type;
    icon.className  = 'toast-icon ' + (type === 'success' ? 'ri-checkbox-circle-fill' : 'ri-close-circle-fill');
    if (toastTimer) clearTimeout(toastTimer);
    toastTimer = setTimeout(() => { toast.className = ''; }, 3200);
}

/* ── Spinner keyframe ── */
const s = document.createElement('style');
s.textContent = '@keyframes spin { to { transform: rotate(360deg); } }';
document.head.appendChild(s);
</script>

</body>
</html>
