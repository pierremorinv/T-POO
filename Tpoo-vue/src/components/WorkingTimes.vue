<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { getWorkingTimes } from '../repository/WorkingTimeRepository' // Importer la fonction getWorkingTimes

const userId = ref(5)
const workingTimes = ref([])

onMounted(async () => {
  const route = useRoute()
  if (route.params.userID) {
    userId.value = route.params.userID
  }
  try {
    workingTimes.value = await getWorkingTimes(userId.value) // Utiliser la fonction importée
    console.log(workingTimes.value)
  } catch (error) {
    console.error('Failed to fetch working times:', error)
  }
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
  width: calc(100% - 20px);
  margin: 10px;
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
