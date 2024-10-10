<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue';
import { fetchUserById, fetchUsers, createUser, deleteUser, updateUser } from '../repository/UserRepository';

const users = reactive([]);
const selected = ref(null);
const prefix = ref('');
const first = ref('');
const last = ref('');
const userId = ref('');
const connectedUser = ref({});

const filteredUsers = computed(() =>
  users.filter((user) =>
    user.username.toLowerCase().startsWith(prefix.value.toLowerCase())
  )
);

watch(selected, (name) => {
  if (name) {
    const [username, email] = name.split(', ');
    first.value = username;
    last.value = email;

    const user = users.find(user => `${user.username}, ${user.email}` === name);
    userId.value = user ? user.id : '';
  }
});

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

async function create() {
  if (first.value && last.value) {
    await createUser({ username: first.value, email: last.value });
    first.value = last.value = '';
    await loadUsers();
  }
}

async function del() {
  if (userId.value) {
    await deleteUser(userId.value);
    selected.value = null;
    await loadUsers();
  }
}

async function update() {
  if (userId.value && first.value && last.value) {
    await updateUser(userId.value, { username: first.value, email: last.value });
    first.value = last.value = '';
    selected.value = null;
    await loadUsers();
  }
}

onMounted(async () => {
  await loadUsers();
  const loggedInUserId = '3'; 
  connectedUser.value = await fetchUserById(loggedInUserId);
});
</script>


<template>
  <div class="User">

    <div v-if="connectedUser && connectedUser.username" class="user-info">
      <h2>Utilisateur connecté</h2>
      <p class="user-detail"><strong>Nom d'utilisateur :</strong> <span class="info-box">{{ connectedUser.username }}</span></p>
      <p class="user-detail"><strong>Email :</strong> <span class="info-box">{{ connectedUser.email }}</span></p>
    </div>

    <div><input v-model="prefix" placeholder="Filter prefix"></div>

    <select size="5" v-model="selected">
      <option v-for="user in filteredUsers" :key="user.id">{{ user.username }}, {{ user.email }}</option>
    </select>

    <label>Username : <input v-model="first"></label>
    <label>Email : <input v-model="last"></label>
    <label>ID : <input v-model="userId" disabled></label> 

    <div class="buttons">
      <button @click="create">Créer</button>
      <button @click="update">Mettre à jour</button>
      <button @click="del">Supprimer</button>
    </div>
  </div>
</template>

<style>
* {
  font-size: inherit;
}
user-info {
  margin-bottom: 20px;
}

/* Les détails de l'utilisateur seront dans des petits rectangles blancs */
user-detail {
  margin-bottom: 10px;
}

/* Le style pour les rectangles blancs */
info-box {
  display: inline-block;
  background-color: white;
  color: black;
  padding: 5px 10px;
  border-radius: 5px;
  font-weight: bold;
  margin-left: 10px;
}

input {
  display: block;
  margin-bottom: 10px;
}

select {
  float: left;
  margin: 0 1em 1em 0;
  width: 14em;
}

.buttons {
  clear: both;
}

button + button {
  margin-left: 5px;
}
</style>
