$htmlPath = "cesilap-landing.html"
$content = Get-Content -Raw -Path $htmlPath

$replacement = @"
      <!-- Image grid -->
      <div class="platforms-grid">
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="Plataforma-Hernia-Inguinal.jpg" alt="Alta resistencia">
          </div>
          <div class="platform-content">
            <h3>Alta resistencia</h3>
            <p>Silicona inyectada que permite la práctica repetida de puntos y suturas sin desgaste.</p>
          </div>
        </div>
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="Plataforma-Hernia-Inguinal.jpg" alt="Destrezas básicas">
          </div>
          <div class="platform-content">
            <h3>Destrezas básicas</h3>
            <p>Soporta más de 15 ejercicios en un entorno realista, utilizando material sintético similar a la piel.</p>
          </div>
        </div>
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="Plataforma-Hernia-Inguinal.jpg" alt="Hernia Inguinal">
          </div>
          <div class="platform-content">
            <h3>Hernia Inguinal</h3>
            <p>Recrea estructuras anatómicas como hernias inguinales para entrenamiento laparoscópico, diseñado para fijadores y mallas.</p>
          </div>
        </div>
      </div>
      <!-- Quote card sim1 -->
"@

$content = $content -replace '(?s)<!-- Image grid -->.*?<!-- Quote card sim1 -->', $replacement
Set-Content -Path $htmlPath -Value $content
Write-Output "HTML updated."
