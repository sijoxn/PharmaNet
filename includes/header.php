<?php
require_once __DIR__ . '/auth.php';
$pageTitle = $pageTitle ?? 'PharmaNet';
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><?php echo e($pageTitle); ?> - PharmaNet</title>
    <link rel="stylesheet" href="assets/css/style.css">
</head>
<body>
<header class="site-header">
    <div class="container header-inner">
        <a href="index.php" class="brand">
            <span class="brand-icon">+</span>
            <span class="brand-text">
                <strong>PharmaNet</strong>
                <small>Unified Sector Pharmacy Network</small>
            </span>
        </a>
        <nav class="main-nav">
            <?php if (isLoggedIn()): ?>
                <span class="nav-user">Welcome, <?php echo e($_SESSION['full_name'] ?? 'User'); ?></span>
                <a href="search.php" class="nav-link">Search Medicines</a>
                <a href="logout.php" class="btn btn-outline-light btn-sm">Logout</a>
            <?php else: ?>
                <a href="login.php" class="btn btn-light btn-sm">Login</a>
            <?php endif; ?>
        </nav>
    </div>
</header>
<main class="main-content">
