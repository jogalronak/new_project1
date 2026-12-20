<?php $user=current_user(); $flash=take_flash(); ?>
<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title><?= e($pageTitle??APP_NAME) ?> | CarePoint</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css" rel="stylesheet">
<link href="assets/css/style.css" rel="stylesheet"></head><body>
<nav class="navbar navbar-expand-lg topbar"><div class="container-fluid px-4"><a class="navbar-brand text-white fw-bold" href="index.php"><i class="fa-solid fa-heart-pulse me-2"></i>CarePoint</a><button class="navbar-toggler bg-light" data-bs-toggle="collapse" data-bs-target="#nav"><span class="navbar-toggler-icon"></span></button><div class="collapse navbar-collapse" id="nav"><div class="ms-auto d-flex align-items-center gap-3 text-white"><span><i class="fa-solid fa-circle-user me-1"></i><?= e($user['name']??'') ?> <small class="opacity-75">(<?= e($user['role']??'') ?>)</small></span><a class="btn btn-sm btn-light" href="logout.php">Logout</a></div></div></div></nav>
<div class="app-shell"><aside class="sidebar"><div class="side-caption">WORKSPACE</div>
<a href="index.php"><i class="fa-solid fa-chart-pie"></i> Dashboard</a>
<?php if(($user['role']??'')==='admin'): ?>
<a href="index.php?page=wards"><i class="fa-solid fa-building"></i> Wards & Beds</a>
<a href="index.php?page=patients"><i class="fa-solid fa-hospital-user"></i> Patients</a>
<a href="index.php?page=admissions"><i class="fa-solid fa-bed-pulse"></i> Admissions</a>
<a href="index.php?page=roster"><i class="fa-solid fa-user-nurse"></i> Nurse Roster</a>
<a href="index.php?page=reports"><i class="fa-solid fa-chart-column"></i> Reports</a>
<?php elseif(($user['role']??'')==='nurse'): ?>
<a href="index.php?page=patients"><i class="fa-solid fa-hospital-user"></i> Patients</a>
<a href="index.php?page=admissions"><i class="fa-solid fa-bed-pulse"></i> Admissions & Discharge</a>
<a href="index.php?page=roster"><i class="fa-solid fa-calendar-days"></i> My Shifts</a>
<?php else: ?>
<a href="index.php?page=my-patients"><i class="fa-solid fa-user-doctor"></i> My Patients</a>
<?php endif; ?>
<div class="sidebar-foot">Hospital Ward Management<br><small>Secure clinical workspace</small></div></aside>
<main class="main-content">
<?php if($flash): ?><div class="alert alert-<?= e($flash['type']) ?> alert-dismissible fade show"><?= e($flash['message']) ?><button class="btn-close" data-bs-dismiss="alert"></button></div><?php endif; ?>
