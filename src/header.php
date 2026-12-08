<?php
header(
    "Content-Security-Policy: " .
    "default-src 'none'; " .
    "script-src 'self' https://cdn.jsdelivr.net;" .
    "connect-src 'self'; " .
    "child-src 'self'; " .
    "img-src 'self' data:; " .
    "font-src 'self' data:; " .
    "style-src 'self' https://cdn.jsdelivr.net; " .
    "frame-ancestors 'none'; " .
    "form-action 'self'; " .
    "base-uri 'self'"
);
?>