<?php
function e($v): string { return htmlspecialchars((string)($v ?? ''), ENT_QUOTES, 'UTF-8'); }
function redirect(string $url): never { header('Location: '.$url); exit; }
function flash(string $type, string $message): void { $_SESSION['flash']=['type'=>$type,'message'=>$message]; }
function take_flash(): ?array { $f=$_SESSION['flash']??null; unset($_SESSION['flash']); return $f; }
function csrf_token(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function verify_csrf(): void {
    if($_SERVER['REQUEST_METHOD']==='POST' && !hash_equals($_SESSION['csrf']??'', $_POST['csrf']??'')) {
        http_response_code(419); exit('Invalid security token. Refresh and try again.');
    }
}
function current_user(): ?array { return $_SESSION['user']??null; }
function require_login(): array { $u=current_user(); if(!$u) redirect('login.php'); return $u; }
function require_role(array $roles): array { $u=require_login(); if(!in_array($u['role'],$roles,true)){http_response_code(403);exit('403 - You are not authorized to access this page.');} return $u; }
function money($n): string { return '₹'.number_format((float)$n,2); }
function valid_date(string $d): bool { $x=DateTime::createFromFormat('Y-m-d',$d); return $x && $x->format('Y-m-d')===$d; }
