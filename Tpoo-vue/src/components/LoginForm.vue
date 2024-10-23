<script>
import { fetchUsers, fetchUserById } from '../repository/UserRepository'
import { useRouter } from 'vue-router'

export default {
  data() {
    return {
      email: '',
      username: '',
      errorMessage: '', // Propriété pour stocker le message d'erreur
      users: [], // Propriété pour stocker la liste des utilisateurs
      userDetails: null // Propriété pour stocker les détails de l'utilisateur connecté
    }
  },
  setup() {
    const router = useRouter()
    return { router }
  },
  methods: {
    async onSubmit() {
      try {
        const userId = await this.checkUser(this.username, this.email)
        if (userId) {
          this.errorMessage = '' // Réinitialiser le message d'erreur en cas de succès
          const userDetails = await fetchUserById(userId) // Récupérer les détails de l'utilisateur
          this.userDetails = userDetails // Stocker les détails de l'utilisateur
          this.router.push({ name: 'workingTimes', params: { userId } }) // Rediriger vers WorkingTimes avec l'ID de l'utilisateur
        } else {
          this.errorMessage = 'Invalid username or email' // Définir le message d'erreur
        }
      } catch (error) {
        console.error('Error during login:', error)
        this.errorMessage = 'An error occurred. Please try again.' // Définir le message d'erreur en cas d'exception
      }
    },
    async checkUser(username, email) {
      try {
        const users = await fetchUsers()
        this.users = users // Stocker les utilisateurs récupérés pour affichage
        const user = users.find((user) => user.username === username && user.email === email)
        return user ? user.id : null // Retourne l'ID de l'utilisateur si trouvé, sinon null
      } catch (error) {
        console.error('Failed to check user:', error)
        return null
      }
    },
    async fetchAndDisplayUsers() {
      try {
        const users = await fetchUsers()
        this.users = users // Stocker les utilisateurs récupérés pour affichage
      } catch (error) {
        console.error('Failed to fetch users:', error)
      }
    }
  },
  mounted() {
    this.fetchAndDisplayUsers() // Récupérer et afficher les utilisateurs lors du montage du composant
  }
}
</script>

<template>
  <div class="container mt-5">
    <form class="form" @submit.prevent="onSubmit">
      <div v-if="errorMessage" class="alert alert-danger">{{ errorMessage }}</div>
      <!-- Div pour afficher le message d'erreur -->
      <div class="form-group">
        <label for="exampleInputUsername">Username</label>
        <input
          type="text"
          class="form-control"
          id="exampleInputUsername"
          v-model="username"
          placeholder="Enter username"
          required
        />
      </div>
      <div class="form-group">
        <label for="exampleInputEmail1">Email address</label>
        <input
          type="email"
          class="form-control"
          id="exampleInputEmail1"
          v-model="email"
          aria-describedby="emailHelp"
          placeholder="Enter email"
          required
        />
        <small id="emailHelp" class="form-text text-muted">
          We'll never share your email with anyone else.
        </small>
      </div>
      <div class="mt-4 text-end">
        <button type="submit" class="btn btn-primary">Login</button>
      </div>
    </form>
    <ul>
      <li v-for="user in users" :key="user.id">{{ user.username }} - {{ user.email }}</li>
    </ul>
    <!-- Liste pour afficher les utilisateurs -->
    <div v-if="userDetails">
      <h3>User Details</h3>
      <p>ID: {{ userDetails.id }}</p>
      <p>Username: {{ userDetails.username }}</p>
      <p>Email: {{ userDetails.email }}</p>
      <!-- Afficher d'autres détails de l'utilisateur ici -->
    </div>
  </div>
</template>

<style>
.form {
  background-color: #484848;
  padding: 5%;
  border-radius: 15px;
}
.alert-danger {
  color: red;
}
</style>
