function toggleFaq(btn) {
      const item = btn.closest('.faq-item');
      const isOpen = item.classList.contains('open');
      document.querySelectorAll('.faq-item.open').forEach(i => i.classList.remove('open'));
      if (!isOpen) item.classList.add('open');
    }
    function handleSubmit(e) {
      e.preventDefault();
      const form = e.target;
      const nombre = form.querySelector('input[type=text]').value;
      const tel = form.querySelector('input[type=tel]').value;
      const msg = encodeURIComponent(``Hola CESILAP! Me interesa reservar mi lugar en el Curso de Laparoscopía.\nNombre: ${ nombre }\nTeléfono: ${ tel }``);
      document.getElementById('thankyou-modal').classList.add('open');
      setTimeout(() => { window.open('https://wa.me/8099615314?text=' + msg, '_blank'); }, 600);
      form.reset();
    }
    const observer = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) { entry.target.style.opacity = '1'; entry.target.style.transform = 'translateY(0)'; }
      });
    }, { threshold: 0.08 });
    document.querySelectorAll('.learn-card,.faculty-card,.testi-card,.include-item,.foryou-item,.sim-small,.sim-big').forEach(el => {
      el.style.opacity = '0'; el.style.transform = 'translateY(24px)';
      el.style.transition = 'opacity .6s ease,transform .6s ease';
      observer.observe(el);
    });