<?php
header('Cache-Control: no-cache, no-store, must-revalidate');
header('Pragma: no-cache');
header('Expires: 0');
header('Content-Type: text/html; charset=utf-8');
$version = time();
?>
<!DOCTYPE html>
<html lang="ar" dir="rtl" translate="no">
  <head>
    <meta charset="UTF-8" />
    <link rel="icon" type="image/svg+xml" href="/vite.svg" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta name="google" content="notranslate" />
    <meta name="description" content="طور نفسك - مدونة تعليمية للعمل على الإنترنت وربح المال" />
    <meta name="theme-color" content="#3b82f6" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <title>طور نفسك - مدونة تعليمية للعمل على الإنترنت</title>
    <script type="module" crossorigin src="/assets/app.js?v=<?php echo $version; ?>"></script>
    <link rel="stylesheet" crossorigin href="/assets/app.css?v=<?php echo $version; ?>">
  </head>
  <body>
    <div id="root"></div>
  </body>
</html>
