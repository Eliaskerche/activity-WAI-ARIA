<?php
function e(?string $s): string { return htmlspecialchars($s ?? '', ENT_QUOTES, 'UTF-8'); }
function brl(float|string $n): string { return 'R$ '.number_format((float)$n,2,',','.'); }
function go(string $path): never { header('Location: '.BASE_URL.'/'.$path); exit; }
function flash(string $type,string $msg): void { $_SESSION['flash']=['type'=>$type,'msg'=>$msg]; }
function takeFlash(): ?array { $f=$_SESSION['flash']??null; unset($_SESSION['flash']); return $f; }
function cartCount(): int { return array_sum($_SESSION['cart']??[]); }
function csrf(): string { if(empty($_SESSION['csrf'])) $_SESSION['csrf']=bin2hex(random_bytes(32)); return $_SESSION['csrf']; }
function checkCsrf(): void { if(!hash_equals($_SESSION['csrf']??'',$_POST['csrf']??'')){http_response_code(419);exit('Sessão expirada. Volte e tente novamente.');} }
function adminOnly(): void { if(empty($_SESSION['admin_id'])) go('admin/login.php'); }
