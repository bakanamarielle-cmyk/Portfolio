document.addEventListener("DOMContentLoaded", () => {
  
  // --- 1. APPARITION FLUIDE AU SCROLL (FADE-IN) ---
  // On cible les éléments majeurs de la structure de ton CSS principal
  const elementsAScroll = document.querySelectorAll(".projet-carte, .competence-item, .timeline-item, .projet-section");
  
  // Application des styles de départ en JavaScript pour éviter les flashs si JS est désactivé
  elementsAScroll.forEach(el => {
    el.style.opacity = "0";
    el.style.transform = "translateY(24px)";
    el.style.transition = "opacity 0.8s cubic-bezier(0.25, 1, 0.5, 1), transform 0.8s cubic-bezier(0.25, 1, 0.5, 1)";
  });

  const scrollObserver = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.style.opacity = "1";
        entry.target.style.transform = "translateY(0)";
        scrollObserver.unobserve(entry.target); // Optionnel : arrête d'observer une fois affiché
      }
    });
  }, { threshold: 0.05 });

  elementsAScroll.forEach(el => scrollObserver.observe(el));


  // --- 2. ANIMATION DES BARRES DE COMPÉTENCES ---
  // Le script va lire la largeur de .competence-barre-remplie si elle possède une propriété width en CSS
  const barresCompetences = document.querySelectorAll(".competence-barre-remplie");
  
  barresCompetences.forEach(barre => {
    // On extrait la largeur définie en ligne ou calculée en CSS, par défaut 0
    const cibleLargeur = barre.style.width || window.getComputedStyle(barre).width;
    barre.style.width = "0px"; // On la remet à zéro pour l'animer
    barre.style.transition = "width 1.5s cubic-bezier(0.1, 1, 0.1, 1)";

    const competenceObserver = new IntersectionObserver((entries) => {
      entries.forEach(entry => {
        if (entry.isIntersecting) {
          entry.target.style.width = cibleLargeur;
          competenceObserver.unobserve(entry.target);
        }
      });
    }, { threshold: 0.1 });

    competenceObserver.observe(barre);
  });


  // --- 3. TRANSITION DE SORTIE DE PAGE (FADE-OUT) ---
  // Ajoute un effet haut de gamme lors du changement de page vers l'étude de cas
  const liensProjets = document.querySelectorAll(".projet-carte, .btn-retour");
  
  liensProjets.forEach(lien => {
    lien.addEventListener("click", (e) => {
      e.preventDefault();
      const href = lien.getAttribute("href");
      
      document.body.style.transition = "opacity 0.4s ease-out";
      document.body.style.opacity = "0";
      
      setTimeout(() => {
        window.location.href = href;
      }, 400);
    });
  });
});

// --- 4. SYSTÈME DE ZOOM POUR IMAGES TECHNIQUES ---
document.addEventListener("DOMContentLoaded", () => {
  const imagesProjets = document.querySelectorAll(".projet-media");
  const viewer = document.getElementById("image-viewer");
  const viewerImg = document.getElementById("viewer-img");
  const closeBtn = document.querySelector(".viewer-close");

  // Si les éléments du viewer existent sur la page active
  if (imagesProjets.length > 0 && viewer && viewerImg) {
    
    imagesProjets.forEach(img => {
      img.addEventListener("click", () => {
        viewer.style.display = "block";
        viewerImg.src = img.src;
        document.body.style.overflow = "hidden"; // Bloque le scroll en arrière-plan
      });
    });

    // Fermer lors du clic sur la croix
    closeBtn.addEventListener("click", () => {
      viewer.style.display = "none";
      document.body.style.overflow = "auto"; // Réactive le scroll
    });

    // Fermer également si l'utilisateur clique n'importe où sur le fond noir
    viewer.addEventListener("click", (e) => {
      if (e.target === viewer || e.target === viewerImg) {
        viewer.style.display = "none";
        document.body.style.overflow = "auto";
      }
    });
  }
});
