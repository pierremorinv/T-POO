<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import {
  getWorkingTimes,
  deleteWorkingTime,
  updateWorkingTime
} from '../repository/WorkingTimeRepository'

const userId = ref(5)
const workingTimes = ref([])

const fetchWorkingTimes = async () => {
  try {
    workingTimes.value = await getWorkingTimes(userId.value)
    console.log(workingTimes.value)
  } catch (error) {
    console.error('Failed to fetch working times:', error)
  }
}

const handleDelete = async (workingTimeId) => {
  try {
    await deleteWorkingTime(userId.value, workingTimeId)
    workingTimes.value = workingTimes.value.filter((wt) => wt.id !== workingTimeId)
  } catch (error) {
    console.error('Failed to delete working time:', error)
  }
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
            <button @click="updateWorkingTime(workingTime.user_id, workingTime.id)">Edit</button>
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
