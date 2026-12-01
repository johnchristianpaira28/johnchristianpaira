<?php
require_once __DIR__.'/db.php';
function e($v){return htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');}
function require_role($roles){ if(!isset($_SESSION['user'])){header('Location: ../login.php');exit;} if(!in_array($_SESSION['user']['role'],$roles,true)){http_response_code(403);exit('Access denied.');} }
function money($n){return '₱'.number_format((float)$n,2);}
