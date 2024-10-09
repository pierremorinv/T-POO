<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'

// Définir les données réactives avec un userId par défaut de 5
const userId = ref(5)
const workingTimes = ref([])

// Méthode pour récupérer les données depuis l'API
const getWorkingTimes = async () => {
  try {
    const response = await fetch(`http://localhost:4000/api/workingtime/${userId.value}`)
    const data = await response.json()
    workingTimes.value = data.data // Mettre à jour le tableau avec les données récupérées
    console.log(data.data)
  } catch (error) {
    console.error('There was a problem with the fetch operation:', error)
  }
}

// Utiliser le hook `onMounted` pour récupérer les données lorsque le composant est monté
onMounted(() => {
  const route = useRoute()
  if (route.params.userID) {
    userId.value = route.params.userID
  }
  getWorkingTimes()
})
</script>

<template>
  <h1>Working Times</h1>
  <div class="container">
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Start</th>
          <th>End</th>
          <th>User ID</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="workingTime in workingTimes" :key="workingTime.id">
          <td>{{ workingTime.id }}</td>
          <td>{{ workingTime.start }}</td>
          <td>{{ workingTime.end }}</td>
          <td>{{ workingTime.user_id }}</td>
        </tr>
      </tbody>
    </table>
  </div>
</template>

<style scoped>
.container {
  width: 100%;
  box-sizing: border-box;
}
h1 {
  text-align: center;
}
table {
  width: calc(100% - 20px); /* Réduire la largeur de la table pour inclure la marge */
  margin: 10px; /* Ajouter une marge de 10px autour de la table */
  text-align: center;
  border-collapse: collapse;
  border: 1px solid black;
  border-radius: 10px;
  -webkit-border-radius: 10px;
  -moz-border-radius: 10px;
  -ms-border-radius: 10px;
  -o-border-radius: 10px;
}
</style>
