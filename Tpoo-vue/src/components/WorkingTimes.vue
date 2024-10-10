<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { BButton, BModal, BTable } from 'bootstrap-vue-next'
import {
  getWorkingTimes,
  deleteWorkingTime,
  updateWorkingTime
} from '../repository/WorkingTimeRepository'

const userId = ref(5)
const workingTimes = ref([])
const isCreateModalVisible = ref(false)
const isEditModalVisible = ref(false)
const currentWorkingTime = ref({})

const fields = ['id', 'start', 'end', 'user_id', { key: 'actions', label: 'Actions' }]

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

const showCreateModal = () => {
  isCreateModalVisible.value = true
}

const closeCreateModal = () => {
  isCreateModalVisible.value = false
}

const showEditModal = (workingTime) => {
  currentWorkingTime.value = { ...workingTime }
  isEditModalVisible.value = true
}

const closeEditModal = () => {
  isEditModalVisible.value = false
}

const saveWorkingTime = () => {
  // Logic to save the working time
  closeCreateModal()
}

// const ModifyWorkingTime = () => {
//   // Logic to update the working time
//   closeEditModal()
// }

onMounted(async () => {
  const route = useRoute()
  if (route.params.userID) {
    userId.value = route.params.userID
  }
  await fetchWorkingTimes()
})
</script>
<template>
  <div class="container">
    <h1>Working Times</h1>
    <b-button @click="showCreateModal">Create a WorkingTime</b-button>

    <!-- Create Modal -->
    <b-modal
      v-model="isCreateModalVisible"
      title="Create a New Working Time"
      @close="closeCreateModal"
      centered
    >
      <template #modal-header>
        <h3>Create a New Working Time</h3>
        <b-button variant="close" @click="closeCreateModal">x</b-button>
      </template>
      <div>
        <input placeholder="Start" type="datetime-local" />
        <input placeholder="End" type="datetime-local" />
      </div>
      <template #modal-body> /></template>
      <template #modal-footer>
        <b-button variant="primary" @click="saveWorkingTime">Save</b-button>
      </template>
    </b-modal>

    <!-- Edit Modal -->
    <b-modal
      v-model="isEditModalVisible"
      title="Edit Working Time"
      @close="closeEditModal"
      centered
    >
      <template #modal-header>
        <h3>Edit Working Time</h3>
        <b-button variant="close" @click="closeEditModal">x</b-button>
      </template>
      <template #modal-body>
        <b-form-input v-model="currentWorkingTime.start" placeholder="Start Time"></b-form-input>
        <b-form-input v-model="currentWorkingTime.end" placeholder="End Time"></b-form-input>
      </template>
      <template #modal-footer>
        <b-button variant="primary" @click="updateWorkingTime">Save</b-button>
      </template>
    </b-modal>

    <b-table class="text-center" striped hover :items="workingTimes" :fields="fields">
      <template #cell(actions)="data">
        <b-button size="sm" @click="showEditModal(data.item)">Edit</b-button>
        <b-button size="sm" variant="danger" @click="handleDelete(data.item.id)">Delete</b-button>
      </template>
    </b-table>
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
</style>
