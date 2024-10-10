<script setup>

import { ref, reactive, computed, watch, onMounted } from 'vue';
import { fetchUserById, fetchUsers, createUser, deleteUser, updateUser } from '../repository/UserRepository';

const users = reactive([]);
const selectedUserId = ref(null);
const prefix = ref('');
const first = ref('');
const last = ref('');
const connectedUser = ref({});
const showModal = ref(false); // État pour afficher/masquer la modale

// Filtrage des utilisateurs
const filteredUsers = computed(() =>
  users.filter((user) =>
    user.username.toLowerCase().startsWith(prefix.value.toLowerCase())
  )
);

// Chargement des utilisateurs
async function loadUsers() {
  const userData = await fetchUsers();
  if (userData && Array.isArray(userData)) {
    users.splice(0, users.length, ...userData.map(user => ({
      id: user.id,
      username: user.username,
      email: user.email,
    })));
  }
}

// Création d'un nouvel utilisateur
async function create() {
  if (first.value && last.value) {
    await createUser({ username: first.value, email: last.value });
    first.value = last.value = '';
    await loadUsers();
  }
}

// Suppression d'un utilisateur
async function del(userId) {
  if (userId) {
    await deleteUser(userId);
    await loadUsers();
  }
}

// Ouvrir la modale pour modifier l'utilisateur
function openModal(user) {
  selectedUserId.value = user.id;
  first.value = user.username;
  last.value = user.email;
  showModal.value = true; // Afficher la modale
}


// Fermer la modale
function closeModal() {
  showModal.value = false;
  selectedUserId.value = null; // Réinitialiser l'utilisateur sélectionné
  first.value = '';
  last.value = '';
}

// Mise à jour d'un utilisateur
async function update() {
  if (selectedUserId.value && first.value && last.value) {
    await updateUser(selectedUserId.value, { username: first.value, email: last.value });
    closeModal(); // Fermer la modale après mise à jour
    await loadUsers();
  }
}

// Chargement des utilisateurs au montage du composant
onMounted(async () => {
  await loadUsers();
  const loggedInUserId = '3'; 
  connectedUser.value = await fetchUserById(loggedInUserId);
});
</script>

<template>
  <div class="User">
    <div><input v-model="prefix" placeholder="recherche"></div>

    <!-- Tableau pour afficher les utilisateurs -->
    <table>
      <thead>
        <tr>
          <th>Nom d'utilisateur</th>
          <th>Email</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <tr v-for="user in filteredUsers" :key="user.id">
          <td>{{ user.username }}</td>
          <td>{{ user.email }}</td>
          <td>
            <button class="edit" @click="openModal(user)">Modifier</button>
            <button class="delete" @click="() => { del(user.id); }">Supprimer</button>
          </td>
        </tr>
      </tbody>
    </table>

    <div>
      <label>Créer un utilisateur : </label>
      <label>Nom d'utilisateur : <input v-model="first" placeholder="Nom d'utilisateur"></label>
      <label>Email : <input v-model="last" placeholder="Email"></label>
    </div>

    <div class="buttons">
      <button @click="create">Créer</button>
    </div>

    <!-- Modale pour modifier l'utilisateur -->
    <div v-if="showModal" class="modal-overlay">
      <div class="modal">
        <h3>Modifier l'utilisateur</h3>
        <label>Nom d'utilisateur : <input v-model="first" placeholder="Nom d'utilisateur"></label>
        <label>Email : <input v-model="last" placeholder="Email"></label>
        <div class="modal-buttons">
          <button class="edit" @click="update">Confirmer</button>
          <button class="delete" @click="closeModal">Annuler</button>
        </div>
      </div>

    </div>
  </div>
</template>

<style>
* {
  font-size: inherit;
}

table {
  width: 100%;
  border-collapse: collapse;
  margin-top: 20px;
}

th, td {
  border: 1px solid #ffffff;
  padding: 8px;
  text-align: left;
}

th {
  background-color: #2d5531;
}

button {
  margin-right: 5px;
}

input {
  display: block;
  margin-bottom: 10px;
}

/* Styles pour la modale */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background-color: rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
}

.modal {
  background: rgb(50, 48, 48);
  padding: 20px;
  border-radius: 15px;
  width: 300px;
  box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
}

.modal-buttons {
  margin-top: 20px;
  display: flex;
  justify-content: space-between;
}
button {
  border: none;
  padding: 10px 20px;
  border-radius: 10px; 
  font-size: 14px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}


button.edit {
  background-color: #2d5531; 
  color: white;
}

button.edit:hover {
  background-color: rgb(27, 100, 42); 
}


button.delete {
  background-color: #dc3545; 
  color: white;
}

button.delete:hover {
  background-color: #c82333; 
}
</style>
