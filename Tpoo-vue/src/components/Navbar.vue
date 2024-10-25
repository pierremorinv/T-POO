<template>
  <b-navbar toggleable="lg" class="custom-navbar">
    <b-navbar-brand href="#">Welcome {{ username }}</b-navbar-brand>

    <!-- Bouton du menu burger -->
    <b-navbar-toggle target="nav-collapse"></b-navbar-toggle>

    <!-- Les éléments du menu qui apparaissent dans le menu burger -->
    <b-collapse id="nav-collapse" is-nav>
      <b-navbar-nav class="justify-content-center">
        <b-nav-item :to="`/user`" class="mx-3">User</b-nav-item>
        <b-nav-item :to="`/chartManager/${userId}`" class="mx-3">Charts Manager</b-nav-item>
        <b-nav-item :to="`/workingTimes/${userId}`" class="mx-3">Working Times</b-nav-item>
        <b-nav-item :to="`/clock/${userId}`" class="mx-3">Clocks Manager</b-nav-item>
        <b-nav-item :to="`/LoginForm`" class="mx-3">Login</b-nav-item>
        <b-nav-item href="#" class="nav-link mx-3">
          <i class="bi bi-exclamation-octagon-fill"></i>
        </b-nav-item>
        <b-nav-item :to="`/LoginForm`" class="nav-link mx-3">
          <i class="bi bi-box-arrow-right"></i>
        </b-nav-item>
      </b-navbar-nav>
    </b-collapse>

    <!-- Modale pour signaler un problème -->
    <b-modal v-model="showReportModal" title="Signaler un problème" hide-footer>
      <div>
        <b-form-group label="Objet du problème">
          <b-form-input
            v-model="problemSubject"
            placeholder="Entrez l'objet du problème"
          ></b-form-input>
        </b-form-group>

        <b-form-group label="Informations supplémentaires">
          <b-form-textarea
            v-model="problemDetails"
            placeholder="Décrivez le problème ici"
            rows="3"
          ></b-form-textarea>
        </b-form-group>
      </div>

      <div class="d-flex justify-content-end mt-3">
        <b-button variant="secondary" @click="closeReportModal">Annuler</b-button>
        <b-button variant="primary" class="ml-2" @click="submitReport">Envoyer</b-button>
      </div>
    </b-modal>
  </b-navbar>
</template>

<script>
import {
  BNavbar,
  BNavbarBrand,
  BNavbarToggle,
  BCollapse,
  BNavbarNav,
  BNavItem
} from 'bootstrap-vue-next'
import 'bootstrap-icons/font/bootstrap-icons.css'

export default {
  name: 'NavBar',
  components: {
    BNavbar,
    BNavbarBrand,
    BNavbarToggle,
    BCollapse,
    BNavbarNav,
    BNavItem,
  },
  data() {
    return {
      username: 'Username', // Remplacer par le user qui sera connecté
      userId: 1 // Remplacer par la méthode appropriée pour obtenir l'ID de l'utilisateur connecté
    }
  }
}
</script>

<style>
.custom-navbar {
  background-color: #484848; /* Couleur de fond de la barre de navigation */
}

.custom-navbar .nav-link {
  color: white !important; /* Couleur des liens de navigation */
}

.custom-navbar .navbar-brand,
.custom-navbar .bi-exclamation-octagon-fill,
.custom-navbar .bi-box-arrow-right {
  color: white !important; /* Couleur des icônes et du titre */
  font-size: 1.5rem; /* Ajuste la taille des icônes ici */
}

/* Couleur pour le lien actif */
.custom-navbar .router-link-active {
  color: #009951 !important; /* Couleur pour le lien actif */
}

/* Styles supplémentaires pour le bouton du menu burger */
.custom-navbar .navbar-toggler {
  border: none; /* Suppression de la bordure du bouton burger */
}

.modal-title {
  font-weight: bold;
  color: white;
}
</style>
