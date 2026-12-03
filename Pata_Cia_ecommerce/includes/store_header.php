<?php require_once __DIR__.'/functions.php'; $flash=takeFlash(); ?>
<!doctype html><html lang="pt-BR"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title><?= e($pageTitle??'Produtos') ?> | <?= STORE_NAME ?></title>
<link rel="preconnect" href="https://fonts.googleapis.com"><link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=DM+Sans:wght@400;500;600;700;800&family=Manrope:wght@600;700;800&display=swap" rel="stylesheet">
<link rel="stylesheet" href="<?= BASE_URL ?>/assets/style.css"></head><body>
<div class="announcement">🐾 Frete grátis em compras acima de R$ 149</div>
<header class="store-header"><a class="logo" href="<?= BASE_URL ?>/index.php"><span class="logo-paw">✿</span><span>PATA <b>& CIA</b><small>amor em cada cuidado</small></span></a>
<form class="header-search" action="<?= BASE_URL ?>/index.php" method="get"><span>⌕</span><input name="q" placeholder="O que seu pet precisa hoje?" value="<?= e($_GET['q']??'') ?>"><button>Buscar</button></form>
<nav class="header-actions"><a href="<?= BASE_URL ?>/index.php#categorias">Categorias</a><a class="cart-link" href="<?= BASE_URL ?>/carrinho.php">♡ <span>Carrinho</span><b><?= cartCount() ?></b></a></nav></header>
<?php if($flash): ?><div class="flash <?= e($flash['type']) ?>"><?= e($flash['msg']) ?></div><?php endif; ?>
<main>
