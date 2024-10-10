<script setup>
import { ref, onMounted } from 'vue'
import { RouterLink, RouterView } from 'vue-router'
import HelloWorld from './components/HelloWorld.vue'
import { fetchUserById } from './repository/UserRepository' 

const connectedUser = ref({ username: '', email: '' });

onMounted(async () => {
  const loggedInUserId = '3'; // Remplacez par l'ID réel de l'utilisateur connecté
  try {
    const user = await fetchUserById(loggedInUserId); // Récupération de l'utilisateur

    // Vérification que l'utilisateur existe et qu'il a bien les propriétés attendues
    if (user && user.data) {
      connectedUser.value = { 
        username: user.data.username, 
        email: user.data.email 
      }; // Mise à jour des données
      console.log('Utilisateur récupéré :', connectedUser.value);
    } else {
      console.warn('Aucun utilisateur trouvé ou données incomplètes.');
    }
  } catch (error) {
    console.error('Erreur lors de la récupération de l\'utilisateur :', error);
  }
});

</script>

<template>
  <header>
    <img alt="Vue logo" class="logo" src="@/assets/logo.svg" width="125" height="125" />

    <div class="wrapper">
      <HelloWorld msg="You did it!" :username="connectedUser.username" :email="connectedUser.email" />

      <nav>
        <RouterLink to="/">Home</RouterLink>
        <RouterLink to="/about">About</RouterLink>
        <RouterLink to="/user">User</RouterLink>
      </nav>
    </div>
  </header>

  <RouterView />
</template>

<style scoped>
header {
  line-height: 1.5;
  max-height: 100vh;
}

.logo {
  display: block;
  margin: 0 auto 2rem;
}

nav {
  width: 100%;
  font-size: 12px;
  text-align: center;
  margin-top: 2rem;
}

nav a.router-link-exact-active {
  color: var(--color-text);
}

nav a.router-link-exact-active:hover {
  background-color: transparent;
}

nav a {
  display: inline-block;
  padding: 0 1rem;
  border-left: 1px solid var(--color-border);
}

nav a:first-of-type {
  border: 0;
}

@media (min-width: 1024px) {
  header {
    display: flex;
    place-items: center;
    padding-right: calc(var(--section-gap) / 2);
  }

  .logo {
    margin: 0 2rem 0 0;
  }

  header .wrapper {
    display: flex;
    place-items: flex-start;
    flex-wrap: wrap;
  }

  nav {
    text-align: left;
    margin-left: -1rem;
    font-size: 1rem;

    padding: 1rem 0;
    margin-top: 1rem;
  }
}
</style>
