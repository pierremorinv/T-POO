<template>
    <nav class="navbar navbar-expand-lg w-100 m-0">
      <div class="container-fluid">
        <!-- Titre de bienvenue à gauche -->
        <a class="navbar-brand" href="#">Welcome {{ username }}</a>
  
        <!-- Menu des pages -->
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
  
        <div class="collapse navbar-collapse" id="navbarNav">
          <RouterLink class="nav-link" to="/user">User</RouterLink>
          <RouterLink class="nav-link" to="/chartManager">Charts Manager</RouterLink>
          <RouterLink class="nav-link" to="/workingTimes">WorkingTimes</RouterLink>
          <RouterLink class="nav-link" to="/clock">Clocks Manager</RouterLink>
        </div>
  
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
  .navbar {
    background-color: #343a40;
  }
  .navbar .nav-link {
    color: white;
    margin-right: 20px;
  }
  
  .navbar-brand,
  .navbar .bi-exclamation-octagon-fill,
  .navbar .bi-box-arrow-right {
    color: white !important;
    font-size: 1.5rem; /* Ajuste la taille de l'icône ici */
  }
  
  .navbar .router-link-active {
    color: #009951 !important;
  }
  </style>