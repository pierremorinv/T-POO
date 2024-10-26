<template>
  <div class="mt-2 text-center">
    <h1>Dashboard</h1>
  </div>
  <div class="Ticket m-2">
    <input v-model="prefix" placeholder="Recherche" />
    <div class="ticket-management">
      <!-- Colonne 1 : Tableau des tickets -->
      <div class="ticket-table">
        <table class="table table-dark table-striped table-hover m-0">
          <thead>
            <tr class="text-center">
              <th>Ticket ID</th>
              <th>Objet</th>
              <th>Actions</th>
            </tr>
          </thead>
          <tbody class="tbody">
            <tr v-for="ticket in filteredTickets" :key="ticket.id">
              <td>{{ ticket.id }}</td>
              <td>{{ ticket.objet }}</td>
              <td>
                <button class="btn custom-view-btn" @click="viewTicket(ticket.id)">
                  <i class="bi bi-eye-fill"></i>
                </button>
                <button class="btn custom-delete-btn" @click="() => deleteTicket(ticket.id)">
                  <i class="bi bi-trash-fill"></i>
                </button>
              </td>
            </tr>
          </tbody>
        </table>
      </div>

      <!-- Colonne 2 : Détails du ticket -->
      <div class="ticket-details" v-if="selectedTicket">
        <h3 class="text-center">Ticket Details</h3>
        <p><strong>User ID:</strong> {{ selectedTicket.id_user }}</p>
        <p><strong>Objet:</strong> {{ selectedTicket.objet }}</p>
        <p><strong>Issue:</strong> {{ selectedTicket.issue }}</p>
        <div class="buttons text-center">
          <button class="btn custom-delete-btn" @click="deleteTicket(selectedTicket.id)">
            Delete
          </button>
          <button class="btn custom-cancel-btn" @click="cancel">Cancel</button>
        </div>
      </div>
    </div>

    <!-- Edit Modal -->
    <b-modal v-model="showModal" title="Update Ticket" @close="closeModal" centered hide-footer>
      <template #modal-header>
        <h3>Update Ticket</h3>
        <b-button variant="close" @click="closeModal">x</b-button>
      </template>
      <div class="mb-3">
        <label for="subject" class="form-label">Subject :</label>
        <b-form-input
          v-model="selectedTicket.objet"
          id="subject"
          placeholder="Subject"
          class="mb-2"
        ></b-form-input>
      </div>
      <div class="mb-3">
        <label for="issue" class="form-label">Issue :</label>
        <b-form-input
          v-model="selectedTicket.issue"
          id="issue"
          placeholder="Issue"
          class="mb-2"
        ></b-form-input>
      </div>
      <div class="d-flex justify-content-end mt-2 w-100">
        <b-button class="custom-create-btn" @click="updateTicket">Confirm</b-button>
        <b-button class="custom-delete-btn" @click="closeModal">Cancel</b-button>
      </div>
    </b-modal>
  </div>
</template>

<script setup>
import { ref, reactive, computed, onMounted } from 'vue'
import { fetchTickets, deleteTicketById, updateTicketById } from '../repository/TicketRepository'

const tickets = reactive([])
const selectedTicket = ref(null)
const prefix = ref('')
const showModal = ref(false) // État pour afficher/masquer la modale

const filteredTickets = computed(() =>
  tickets.filter((ticket) => {
    const searchTerm = prefix.value.toLowerCase()
    return ticket.objet && ticket.objet.toLowerCase().includes(searchTerm)
  })
)

// Chargement des tickets
async function loadTickets() {
  const ticketData = await fetchTickets()
  if (ticketData && Array.isArray(ticketData)) {
    tickets.splice(
      0,
      tickets.length,
      ...ticketData.map((ticket) => ({
        id: ticket.id,
        objet: ticket.objet,
        issue: ticket.issue,
        id_user: ticket.id_user
      }))
    )
  }
}

// Afficher les détails du ticket
async function viewTicket(ticketId) {
  const ticket = tickets.find((t) => t.id === ticketId)
  if (ticket) {
    selectedTicket.value = ticket
    showModal.value = true
  }
}

// Supprimer un ticket
async function deleteTicket(ticketId) {
  if (ticketId) {
    await deleteTicketById(ticketId)
    await loadTickets()
    selectedTicket.value = null // Clear selected ticket after deletion
  }
}

// Mettre à jour un ticket
async function updateTicket() {
  if (selectedTicket.value) {
    await updateTicketById(selectedTicket.value.id, {
      objet: selectedTicket.value.objet,
      issue: selectedTicket.value.issue
    })
    await loadTickets()
    closeModal()
  }
}

// Annuler la sélection du ticket
function cancel() {
  selectedTicket.value = null
}

// Fermer la modale
function closeModal() {
  showModal.value = false
  selectedTicket.value = null
}

// Chargement des tickets au montage du composant
onMounted(async () => {
  await loadTickets()
})
</script>

<style scoped>
.ticket-management {
  display: flex;
  gap: 20px;
  justify-content: space-between;
}

.ticket-table {
  flex: 2;
}

.ticket-details {
  flex: 1;
  background-color: rgb(50, 48, 48);
  padding: 20px;
  border-radius: 10px;
  color: white;
}

/* Styles personnalisés pour les boutons */
.custom-view-btn,
.custom-delete-btn,
.custom-cancel-btn {
  border-radius: 10px;
}

.custom-view-btn {
  background-color: #007bff;
  color: white;
}

.custom-view-btn:hover {
  background-color: #0056b3;
}

.custom-delete-btn {
  background-color: #dc3545;
  color: white;
}

.custom-delete-btn:hover {
  background-color: #c82333;
}

.custom-cancel-btn {
  background-color: #6c757d;
  color: white;
}

.custom-cancel-btn:hover {
  background-color: #5a6268;
}

/* Styles personnalisés pour la modale */
.custom-modal {
  background-color: rgb(50, 48, 48);
  color: white;
  border-radius: 15px;
  padding: 20px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.modal-header,
.modal-footer {
  border-bottom: 1px solid #dee2e6;
}

/* Adjustments for input and tables */
input {
  display: block;
  margin-bottom: 10px;
}

label {
  margin-bottom: 5px;
  display: block;
}

table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 20px;
}

th,
td {
  text-align: center;
  border: 1px solid #3d3a3a;
  padding: 8px;
  color: white;
}

th {
  background-color: #2c2e2c;
}

/* Alternance de couleurs pour les lignes */
:deep(tbody tr:nth-child(even)) {
  background-color: #4f4e4e; /* Gris plus clair */
}

:deep(tbody tr:nth-child(odd)) {
  background-color: #212020; /* Gris foncé */
}

/* Hover effect for table rows */
:deep(tbody tr:hover) {
  background-color: #3a3a3a; /* Couleur de survol */
}

button {
  margin-right: 5px;
}

/* Mobile View */
@media (max-width: 768px) {
  .ticket-management {
    flex-direction: column;
  }

  .ticket-table,
  .ticket-details {
    width: 100%;
  }

  .ticket-table-wrapper {
    overflow-x: auto;
  }
}
</style>
