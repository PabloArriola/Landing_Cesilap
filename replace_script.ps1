$content = Get-Content -Raw -Path "cesilap-landing.html"
$content = $content -replace '(?s)(<div class="sim-sphere"[^>]*>)\s*<img\s+src="data:image/[^"]+".*?>', '$1<img src="assets/simulador_final.png" alt="Simulador Estudio3" class="sim-img-animated">'
Set-Content -Path "cesilap-landing.html" -Value $content
