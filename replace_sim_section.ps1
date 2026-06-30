$htmlPath = "cesilap-landing.html"
$content = Get-Content -Raw -Path $htmlPath

$replacement = @"
      <!-- Simulator split header -->
      <div class="sim-hero-split">
        <div class="sim-hero-content">
          <span class="section-tag" style="color:var(--green-pale); letter-spacing: 0.1em; text-transform: uppercase; font-size: 13px; font-weight: 800; display: block; margin-bottom: 12px;">LAPAROSCOPÍA CONVENCIONAL</span>
          <h2 class="section-title" style="font-size: 48px; line-height: 1.1; margin-bottom: 24px; color: #fff; letter-spacing: -0.02em;">OFA 360</h2>
          
          <p style="font-size: 18px; font-weight: 700; color: #fff; margin-bottom: 24px; line-height: 1.5;">Nuevo simulador para laparoscopía que supera la experiencia de entrenamiento de cualquier simulador actual.</p>
          
          <p style="font-size: 15px; color: rgba(255,255,255,0.7); margin-bottom: 16px; line-height: 1.6;">OFA es un simulador laparoscópico con plataformas 360º que permite cambiar de escenario en unos segundos sin necesidad de mover la cámara.</p>
          
          <p style="font-size: 15px; color: rgba(255,255,255,0.7); margin-bottom: 16px; line-height: 1.6;">La plataforma de los simuladores OFA, es el resultado de la innovación en proponer una base convexa y de posición oblicua. Las terminaciones en silicona resaltan el reflejo de las vísceras y peritoneo.</p>
          
          <p style="font-size: 15px; color: rgba(255,255,255,0.7); line-height: 1.6;">OFA permite intercambiar diferentes tipos de plataformas que involucre ejercicios básicos y avanzados.</p>
        </div>
        <div class="sim-hero-media">
          <img src="assets/surgeons.png" class="sim-bg-img" alt="Cirujanos entrenando">
          <img src="assets/simulador_final.png" class="sim-overlay-img sim-img-animated" alt="Simulador OFA 360">
        </div>
      </div>

      <!-- Image grid -->
      <div class="platforms-grid">
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="assets/plataforma1.jpg" alt="Plataforma de ejercicios de alta resistencia">
          </div>
          <div class="platform-content">
            <h3 style="color: #fff; font-size: 18px; font-weight: 700;">Plataforma de ejercicios de alta resistencia</h3>
            <p style="color: rgba(255, 255, 255, 0.65); font-size: 14px; line-height: 1.6;">Diseñado específicamente para profesionales que dan sus primeros pasos en cirugía laparoscópica, nuestro simulador es ideal para diversas especialidades como ginecología, urología, cirugía general, entre otras. Los ejercicios de silicona inyectada, con gran dureza, permiten prácticas repetidas de puntos y suturas sin desgaste, brindando una formación duradera y efectiva.</p>
          </div>
        </div>
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="assets/plataforma2.jpg" alt="Plataforma de ejercicios de destrezas básicas">
          </div>
          <div class="platform-content">
            <h3 style="color: #fff; font-size: 18px; font-weight: 700;">Plataforma de ejercicios de destrezas básicas</h3>
            <p style="color: rgba(255, 255, 255, 0.65); font-size: 14px; line-height: 1.6;">Brinda la posibilidad de realizar más de 15 ejercicios diferentes con un entorno realista. Posee material sintético similar a la piel humana para hacer que el entrenamiento sea como trabajar con tejido humano.</p>
          </div>
        </div>
        <div class="platform-card">
          <div class="platform-img-wrap">
            <img src="assets/plataforma3.jpg" alt="Plataforma Hernia Inguinal">
          </div>
          <div class="platform-content">
            <h3 style="color: #fff; font-size: 18px; font-weight: 700;">Plataforma Hernia Inguinal</h3>
            <p style="color: rgba(255, 255, 255, 0.65); font-size: 14px; line-height: 1.6;">Recrea las estructuras anatómicas fundamentales desde la visión laparoscópica ofreciendo una experiencia de entrenamiento sin igual. Está diseñada para el uso de fijadores y mallas de hasta 17 cm de largo y 13 cm de alto, para una experiencia versátil y eficaz. El PERITONEO, con su textura, capacidad de tensión y estética innovadora, añade autenticidad a cada ejercicio, haciendo que la práctica sea excepcionalmente realista.</p>
          </div>
        </div>
      </div>
      
      <div style="text-align: center; margin-top: 48px; padding-bottom: 24px;">
        <h3 style="color: var(--green-pale); font-size: 20px; font-weight: 500; line-height: 1.5; max-width: 600px; margin: 0 auto;">Las plataformas vienen con el simulador OFA 360 y se intercambian en forma fácil y sin herramientas.</h3>
      </div>
"@

$startTag = '<div class="section-header">'
$endTag = '<!-- Quote card sim1 -->'

$startIndex = $content.IndexOf($startTag)
$endIndex = $content.IndexOf($endTag)

if ($startIndex -ge 0 -and $endIndex -gt $startIndex) {
    $before = $content.Substring(0, $startIndex)
    $after = $content.Substring($endIndex)
    $newContent = $before + $replacement + "`r`n      " + $after
    Set-Content -Path $htmlPath -Value $newContent
    Write-Output "HTML successfully replaced."
} else {
    Write-Output "Could not find tags."
}
