<template>
  <b-navbar toggleable="lg" type="dark" variant="dark">
    <b-navbar-brand href="#">Welcome {{ username }}</b-navbar-brand>

    <!-- Bouton du menu burger -->
    <b-navbar-toggle target="nav-collapse"></b-navbar-toggle>

    <!-- Les éléments du menu qui apparaissent dans le menu burger -->
    <b-collapse id="nav-collapse" is-nav>
      <b-navbar-nav>
        <b-nav-item to="/user">User</b-nav-item>
        <b-nav-item to="/chartManager">Charts Manager</b-nav-item>
        <b-nav-item to="/workingTimes">Working Times</b-nav-item>
        <b-nav-item to="/clock">Clocks Manager</b-nav-item>
        <b-nav-item href="#" class="nav-link">
          <i class="bi bi-exclamation-octagon-fill"></i>
        </b-nav-item>
        <b-nav-item href="#" class="nav-link">
          <i class="bi bi-box-arrow-right"></i>
        </b-nav-item>
      </b-navbar-nav>
    </b-collapse>
  </b-navbar>
</template>

<script>
import { BNavbar, BNavbarBrand, BNavbarToggle, BCollapse, BNavbarNav, BNavItem } from 'bootstrap-vue-next';
import 'bootstrap-icons/font/bootstrap-icons.css';

export default {
  name: 'NavBar',
  components: {
    BNavbar,
    BNavbarBrand,
    BNavbarToggle,
    BCollapse,
    BNavbarNav,
    BNavItem
  },
  data() {
    return {
      username: 'Username' // Remplacer par le user qui sera connecté
    };
  }
};
</script>

<style scoped>
.navbar {
  background-color: #4b4d4f; /* Couleur de fond de la barre de navigation */
}

.navbar .nav-link {
  color: white; /* Couleur des liens de navigation */
  margin-right: 20px; /* Espacement entre les liens */
}

.navbar-brand,
.navbar .bi-exclamation-octagon-fill,
.navbar .bi-box-arrow-right {
  color: white !important; /* Couleur des icônes et du titre */
  font-size: 1.5rem; /* Ajuste la taille des icônes ici */
}

/* Couleur pour le lien actif */
.navbar .router-link-active {
  color: #009951 !important;
}

/* Styles supplémentaires pour le bouton du menu burger */
.navbar-toggler {
  border: none; /* Suppression de la bordure du bouton burger */
}
</style>
