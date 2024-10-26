<script setup>
import { ref, onMounted, onBeforeUnmount, watch } from 'vue'
import { useRoute } from 'vue-router'
import { BButton, BModal, BFormInput } from 'bootstrap-vue-next'
import {
  getWorkingTimes,
  deleteWorkingTime,
  updateWorkingTime,
  addWorkingTime
} from '../repository/WorkingTimeRepository'

const route = useRoute()
const userId = ref(route.params.userId)
const workingTimes = ref([])
const isCreateModalVisible = ref(false)
const isEditModalVisible = ref(false)
const currentWorkingTime = ref({})
const newWorkingTime = ref({
  start: '',
  end: '',
  user_id: userId.value
})

// Réinitialiser les formulaires
const resetForms = () => {
  newWorkingTime.value = {
    start: '',
    end: '',
    user_id: userId.value
  }
  currentWorkingTime.value = {}
}

const formatDateTime = (dateTime) => {
  if (!dateTime) return ''
  const date = new Date(dateTime)
  const year = date.getFullYear()
  const month = String(date.getMonth() + 1).padStart(2, '0')
  const day = String(date.getDate()).padStart(2, '0')
  const hours = String(date.getHours()).padStart(2, '0')
  const minutes = String(date.getMinutes()).padStart(2, '0')
  const seconds = String(date.getSeconds()).padStart(2, '0')
  return `${year}-${month}-${day}T${hours}:${minutes}:${seconds}`
}

// Initialisation de la page
const initializePage = async () => {
  try {
    await fetchWorkingTimes()
    resetForms()
  } catch (error) {
    console.error('Failed to initialize page:', error)
  }
}

const fetchWorkingTimes = async () => {
  try {
    if (!userId.value) return
    workingTimes.value = await getWorkingTimes(userId.value)
    console.log('Working times fetched:', workingTimes.value)
  } catch (error) {
    console.error('Failed to fetch working times:', error)
    workingTimes.value = []
  }
}

const handleDelete = async (workingTimeId) => {
  if (!confirm('Are you sure you want to delete this working time?')) return

  try {
    await deleteWorkingTime(userId.value, workingTimeId)
    workingTimes.value = workingTimes.value.filter((wt) => wt.id !== workingTimeId)
    console.log('Working time deleted successfully')
  } catch (error) {
    console.error('Failed to delete working time:', error)
    alert('Failed to delete working time. Please try again.')
  }
}

const showCreateModal = () => {
  resetForms()
  isCreateModalVisible.value = true
}

const closeCreateModal = () => {
  isCreateModalVisible.value = false
  resetForms()
}

const showEditModal = (workingTime) => {
  currentWorkingTime.value = {
    ...workingTime,
    start: formatDateTime(workingTime.start),
    end: formatDateTime(workingTime.end)
  }
  console.log('Editing working time:', currentWorkingTime.value)
  isEditModalVisible.value = true
}

const closeEditModal = () => {
  isEditModalVisible.value = false
  resetForms()
}

const validateWorkingTime = (start, end) => {
  if (!start || !end) {
    alert('Please fill in both start and end times')
    return false
  }
  if (new Date(start) >= new Date(end)) {
    alert('Start time must be before end time')
    return false
  }
  return true
}

const saveWorkingTime = async () => {
  try {
    if (!validateWorkingTime(newWorkingTime.value.start, newWorkingTime.value.end)) return

    const formattedWorkingTime = {
      start: formatDateTime(newWorkingTime.value.start),
      end: formatDateTime(newWorkingTime.value.end)
    }
    console.log('Creating new working time:', formattedWorkingTime)

    const createdWorkingTime = await addWorkingTime(
      { workingtime: formattedWorkingTime },
      userId.value
    )
    console.log('Working time created successfully')
    workingTimes.value.push(createdWorkingTime)
    closeCreateModal()
  } catch (error) {
    console.error('Failed to create working time:', error)
    alert('Failed to create working time. Please try again.')
  }
}

const updateAWorkingTime = async () => {
  try {
    if (!validateWorkingTime(currentWorkingTime.value.start, currentWorkingTime.value.end)) return

    console.log('Updating working time:', currentWorkingTime.value)
    const updatedWorkingTime = await updateWorkingTime(
      userId.value,
      currentWorkingTime.value.id,
      currentWorkingTime.value
    )
    console.log('Working time updated successfully')

    const index = workingTimes.value.findIndex((wt) => wt.id === updatedWorkingTime.id)
    if (index !== -1) {
      workingTimes.value[index] = updatedWorkingTime
    }
    closeEditModal()
  } catch (error) {
    console.error('Failed to update working time:', error)
    alert('Failed to update working time. Please try again.')
  }
}

// Surveillance des changements de route
watch(
  () => route.params.userId,
  async (newUserId) => {
    if (newUserId) {
      userId.value = newUserId
      await initializePage()
    }
  },
  { immediate: true }
)

onMounted(async () => {
  await initializePage()
})

onBeforeUnmount(() => {
  workingTimes.value = []
  resetForms()
})
</script>

<template>
  <div class="container" v-if="userId">
    <div class="mt-2 mb-4">
      <h1 class="text-center">Working Times</h1>
    </div>

    <div class="mb-4 text-center">
      <b-button @click="showCreateModal" class="custom-create-btn"> Create a WorkingTime </b-button>
    </div>

    <!-- Create Modal -->
    <b-modal
      v-model="isCreateModalVisible"
      title="Create a New Working Time"
      @hide="closeCreateModal"
      centered
      hide-footer
      class="custom-modal"
    >
      <template #modal-header>
        <h3>Create a New Working Time</h3>
        <b-button variant="close" @click="closeCreateModal">×</b-button>
      </template>

      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label">Start Date</label>
          <b-form-input
            v-model="newWorkingTime.start"
            type="datetime-local"
            required
          ></b-form-input>
        </div>

        <div class="mb-3">
          <label class="form-label">End Date</label>
          <b-form-input v-model="newWorkingTime.end" type="datetime-local" required></b-form-input>
        </div>
      </div>

      <div class="d-flex justify-content-end mt-3">
        <b-button class="custom-create-btn" @click="saveWorkingTime">Save</b-button>
      </div>
    </b-modal>

    <!-- Edit Modal -->
    <b-modal
      v-model="isEditModalVisible"
      title="Edit Working Time"
      @hide="closeEditModal"
      centered
      hide-footer
      class="custom-modal"
    >
      <template #modal-header>
        <h3>Edit Working Time</h3>
        <b-button variant="close" @click="closeEditModal">×</b-button>
      </template>

      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label">Start Date</label>
          <b-form-input
            v-model="currentWorkingTime.start"
            type="datetime-local"
            required
          ></b-form-input>
        </div>

        <div class="mb-3">
          <label class="form-label">End Date</label>
          <b-form-input
            v-model="currentWorkingTime.end"
            type="datetime-local"
            required
          ></b-form-input>
        </div>
      </div>

      <div class="d-flex justify-content-end mt-3">
        <b-button class="custom-create-btn" @click="updateAWorkingTime">Save</b-button>
      </div>
    </b-modal>

    <div class="table-responsive">
      <table v-if="workingTimes.length" class="table table-dark table-striped table-hover m-0">
        <thead>
          <tr class="text-center">
            <th>ID</th>
            <th>Start</th>
            <th>End</th>
            <th>User ID</th>
            <th>Actions</th>
          </tr>
        </thead>
        <tbody>
          <tr v-for="workingTime in workingTimes" :key="workingTime.id" class="text-center">
            <td>{{ workingTime.id }}</td>
            <td>{{ new Date(workingTime.start).toLocaleString() }}</td>
            <td>{{ new Date(workingTime.end).toLocaleString() }}</td>
            <td>{{ workingTime.user_id }}</td>
            <td>
              <div class="d-flex align-items-center justify-content-center gap-2">
                <button class="custom-edit-btn" @click="showEditModal(workingTime)" title="Edit">
                  <i class="bi bi-pencil-fill"></i>
                </button>
                <button
                  class="custom-delete-btn"
                  @click="handleDelete(workingTime.id)"
                  title="Delete"
                >
                  <i class="bi bi-trash-fill"></i>
                </button>
              </div>
            </td>
          </tr>
        </tbody>
      </table>

      <div v-else class="text-center mt-4">
        <p>No working times found. Create one to get started!</p>
      </div>
    </div>
  </div>
</template>

<style scoped>
.container {
  width: 100%;
  box-sizing: border-box;
  padding: 1rem;
}

.table-responsive {
  overflow-x: auto;
  -webkit-overflow-scrolling: touch;
}

.table-dark {
  background-color: #343a40;
  color: #f8f9fa;
}

.table-dark tbody tr:nth-child(odd) {
  background-color: #495057;
}

.table-dark tbody tr:nth-child(even) {
  background-color: #6c757d;
}

.table-dark thead {
  background-color: #212529;
  color: #fff;
}

.table-dark th,
.table-dark td {
  border-color: #6c757d;
  padding: 0.75rem;
  vertical-align: middle;
}

.table-dark tbody tr:hover {
  background-color: #3a3a3a;
  transition: background-color 0.2s ease;
}

.custom-edit-btn,
.custom-delete-btn {
  padding: 0.5rem;
  border: none;
  background-color: transparent;
  cursor: pointer;
  transition: transform 0.2s ease;
}

.custom-edit-btn:hover,
.custom-delete-btn:hover {
  transform: scale(1.1);
}

.custom-edit-btn i {
  color: #28a745;
  font-size: 1.1rem;
}

.custom-delete-btn i {
  color: #dc3545;
  font-size: 1.1rem;
}

.custom-create-btn {
  background-color: #007bff;
  color: white;
  border: none;
  padding: 0.5rem 1rem;
  border-radius: 0.25rem;
  transition: background-color 0.2s ease;
}

.custom-create-btn:hover {
  background-color: #0056b3;
}

.custom-modal {
  background-color: rgb(50, 48, 48);
  color: white;
}

.modal-header,
.modal-footer {
  border-color: #dee2e6;
}

.form-label {
  margin-bottom: 0.5rem;
  color: #f8f9fa;
}

/* Responsive adjustments */
@media (max-width: 768px) {
  .container {
    padding: 0.5rem;
  }

  .table th,
  .table td {
    padding: 0.5rem;
  }

  .custom-edit-btn i,
  .custom-delete-btn i {
    font-size: 1rem;
  }
}
</style>
