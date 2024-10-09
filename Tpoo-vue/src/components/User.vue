<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'

const users = reactive([]); // Changer le nom de "names" à "users" pour plus de clarté
const selected = ref(null); // Changez la valeur par défaut en null
const prefix = ref('');
const first = ref('');
const last = ref('');
const userId = ref(''); // Ajouter une référence pour l'ID de l'utilisateur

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

    // Mettre à jour l'ID de l'utilisateur sélectionné
    const user = users.find(user => `${user.username}, ${user.email}` === name);
    userId.value = user ? user.id : ''; // Mettre à jour l'ID
  }
});

async function fetchUsers() {
  try {
    const response = await fetch('http://localhost:4000/api/users');
    if (!response.ok) {
      throw new Error('Erreur lors de la récupération des utilisateurs');
    }

    const data = await response.json();
    console.log(data);
    
    // Assume que data.data contient un tableau d'utilisateurs
    if (data.data && Array.isArray(data.data)) {
      // Met à jour le tableau users avec les utilisateurs récupérés
      users.splice(0, users.length, ...data.data.map(user => ({
        id: user.id, // Inclure l'ID
        username: user.username,
        email: user.email,
      })));
    } else {
      console.error('Les données reçues ne sont pas au format attendu :', data);
    }
  } catch (error) {
    console.error('Erreur :', error);
  }
}

async function create() {
  if (hasValidInput()) {
    const userData = {
      username: first.value,
      email: last.value
    };

    try {
      const response = await fetch('http://localhost:4000/api/users', {
        method: 'POST',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify(userData),
      });

      if (!response.ok) {
        throw new Error('Erreur lors de la création de l\'utilisateur');
      }

      // Réinitialise les champs d'entrée
      first.value = last.value = '';

      // Récupère la liste mise à jour des utilisateurs
      await fetchUsers();
    } catch (error) {
      console.error('Erreur :', error);
    }
  }
}

async function del() {
  if (selected.value) {
    const userToDelete = users.find(user => `${user.username}, ${user.email}` === selected.value);
    
    if (!userToDelete) {
      console.error('Utilisateur non trouvé pour le nom d\'utilisateur :', selected.value);
      return;
    }

    const userId = userToDelete.id; // Récupérer l'ID de l'utilisateur sélectionné
    try {
      const response = await fetch(`http://localhost:4000/api/users/${userId}`, {
        method: 'DELETE',
      });

      if (!response.ok) {
        throw new Error('Erreur lors de la suppression de l\'utilisateur');
      }

      // Réinitialise la sélection
      selected.value = null;

      // Récupère la liste mise à jour des utilisateurs
      await fetchUsers();
    } catch (error) {
      console.error('Erreur lors de la suppression :', error);
    }
  } else {
    console.error('Aucun utilisateur sélectionné');
  }
}

async function update() {
  if (selected.value && hasValidInput()) {
    const userToUpdate = users.find(user => `${user.username}, ${user.email}` === selected.value);

    if (!userToUpdate) {
      console.error('Utilisateur non trouvé pour la mise à jour.');
      return;
    }

    const updatedUserData = {
      username: first.value,
      email: last.value
    };

    try {
      const response = await fetch(`http://localhost:4000/api/users/${userToUpdate.id}`, {
        method: 'PUT',
        headers: {
          'Content-Type': 'application/json',
        },
        body: JSON.stringify(updatedUserData),
      });

      if (!response.ok) {
        throw new Error('Erreur lors de la mise à jour de l\'utilisateur');
      }

      // Réinitialise les champs d'entrée
      first.value = last.value = '';
      selected.value = null; // Réinitialise la sélection
      userId.value = ''; // Réinitialise l'ID

      // Récupère la liste mise à jour des utilisateurs
      await fetchUsers();
    } catch (error) {
      console.error('Erreur lors de la mise à jour :', error);
    }
  } else {
    console.error('Aucun utilisateur sélectionné ou données invalides.');
  }
}


function hasValidInput() {
  return first.value.trim() && last.value.trim();
}

onMounted(() => {
  fetchUsers();
})
</script>

<template>
  <div class="User">
    <div><input v-model="prefix" placeholder="Filter prefix"></div>

    <select size="5" v-model="selected">
      <option v-for="user in filteredUsers" :key="user.id">{{ user.username }}, {{ user.email }}</option>
    </select>

    <label>Username : <input v-model="first"></label>
    <label>Email : <input v-model="last"></label>
    <label>ID : <input v-model="userId" disabled></label> <!-- Ajouter un champ pour afficher l'ID -->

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
