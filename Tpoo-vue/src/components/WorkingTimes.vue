<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import Modal from '../components/modal.vue'
import {
  getWorkingTimes,
  deleteWorkingTime,
  updateWorkingTime
} from '../repository/WorkingTimeRepository'

// Déclaration des variables réactives
const userId = ref(5)
const workingTimes = ref([])
const isModalVisible = ref(false)

// Fonction pour récupérer les temps de travail
const fetchWorkingTimes = async () => {
  try {
    workingTimes.value = await getWorkingTimes(userId.value)
    console.log(workingTimes.value)
  } catch (error) {
    console.error('Failed to fetch working times:', error)
  }
}

// Fonction pour supprimer un temps de travail
const handleDelete = async (workingTimeId) => {
  try {
    await deleteWorkingTime(userId.value, workingTimeId)
    workingTimes.value = workingTimes.value.filter((wt) => wt.id !== workingTimeId)
  } catch (error) {
    console.error('Failed to delete working time:', error)
  }
}

const showModal = () => {
  isModalVisible.value = true
}

const closeModal = () => {
  isModalVisible.value = false
}

onMounted(async () => {
  const route = useRoute()
  if (route.params.userID) {
    userId.value = route.params.userID
  }
  await fetchWorkingTimes()
})
</script>

<template>
  <h1>Working Times</h1>
  <button @click="showModal">Create a WorkingTime</button>

  <Modal v-if="isModalVisible" @close="closeModal">
    <template #header>
      <h3>Create a New Working Time</h3>
      <button class="btn-close" @click="closeModal">x</button>
    </template>
    <template #body>
      <!-- Formulaire ou contenu pour créer un nouveau temps de travail -->
    </template>
    <template #footer>
      <button class="btn-green" @click="closeModal">Save</button>
    </template>
  </Modal>

  <div class="container">
    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Start</th>
          <th>End</th>
          <th>User ID</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="workingTime in workingTimes" :key="workingTime.id">
          <td>{{ workingTime.id }}</td>
          <td>{{ workingTime.start }}</td>
          <td>{{ workingTime.end }}</td>
          <td>{{ workingTime.user_id }}</td>
          <td>
            <button @click="showModal()">Edit</button>
            <Modal v-if="isModalVisible" @close="closeModal">
              <template #header>
                <h3>Create a New Working Time</h3>
                <button class="btn-close" @click="closeModal">x</button>
              </template>
              <template #body>
                <!-- Formulaire ou contenu pour créer un nouveau temps de travail -->
              </template>
              <template #footer>
                <button @click="updateWorkingTime(workingTime.user_id, workingTime.id)">
                  Edit
                </button>
                <button class="btn-green" @click="closeModal">Save</button>
              </template>
            </Modal>
            <button @click="handleDelete(workingTime.id)">Delete</button>
          </td>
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
