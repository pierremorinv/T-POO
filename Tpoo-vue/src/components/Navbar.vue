<template>
  <nav class="navbar navbar-expand-lg w-100 m-0">
    <div class="container-fluid">
      <!-- Titre de bienvenue à gauche -->
      <a class="navbar-brand" href="#">Welcome {{ username }}</a>

      <!-- Bouton burger pour mobile -->
      <button
        class="navbar-toggler"
        type="button"
        data-bs-toggle="collapse"
        data-bs-target="#navbarNav"
        aria-controls="navbarNav"
        aria-expanded="false"
        aria-label="Toggle navigation"
      >
        <span class="navbar-toggler-icon"></span>
      </button>

      <!-- Menu des pages -->
      <div class="collapse navbar-collapse" id="navbarNav">
        <ul class="navbar-nav me-auto mb-2 mb-lg-0">
          <li class="nav-item">
            <RouterLink class="nav-link" to="/user">User</RouterLink>
          </li>
          <li class="nav-item">
            <RouterLink class="nav-link" to="/chartManager">Charts Manager</RouterLink>
          </li>
          <li class="nav-item">
            <RouterLink class="nav-link" to="/workingTimes">WorkingTimes</RouterLink>
          </li>
          <li class="nav-item">
            <RouterLink class="nav-link" to="/clock">Clocks Manager</RouterLink>
          </li>
        </ul>

        <!-- Icônes à droite -->
        <div class="d-flex">
          <a href="#" class="nav-link">
            <i class="bi bi-exclamation-octagon-fill"></i>
          </a>
          <a href="#" class="nav-link">
            <i class="bi bi-box-arrow-right"></i>
          </a>
        </div>
      </div>
    </div>
  </nav>
</template>

<script>
import 'bootstrap-icons/font/bootstrap-icons.css'
export default {
  name: 'NavBar',
  data() {
    return {
      username: 'Username' // Remplacer par le user qui sera connecté
    }
  }
}
</script>

<style scoped>
/* Styles de base de la navbar */
.navbar {
  background-color: #343a40;
}

/* Liens de navigation */
.navbar .nav-link {
  color: white;
  margin-right: 20px;
}

/* Marque et icônes */
.navbar-brand,
.navbar .bi-exclamation-octagon-fill,
.navbar .bi-box-arrow-right {
  color: white !important;
  font-size: 1.5rem; /* Taille des icônes */
}

/* Activer la couleur verte lorsqu'un lien est actif */
.navbar .router-link-active {
  color: #009951 !important;
}

/* Cacher les icônes sur mobile pour les centrer dans la navbar */
@media (max-width: 992px) {
  .navbar .d-flex {
    justify-content: center;
    margin-top: 10px;
  }

  .navbar .nav-link {
    margin-right: 0; /* Éviter trop d'espacement sur mobile */
  }
}
</style>
