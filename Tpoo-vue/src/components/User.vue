<script setup>
import { ref, reactive, computed, watch, onMounted } from 'vue'

const names = reactive([])
const selected = ref('')
const prefix = ref('')
const first = ref('')
const last = ref('')

const filteredNames = computed(() =>
  names.filter((n) =>
    n.toLowerCase().startsWith(prefix.value.toLowerCase())
  )
)

watch(selected, (name) => {
  ;[last.value, first.value] = name.split(', ')
})


async function fetchUsers() {
  try {
    const response = await fetch('http://localhost:4000/api/users');
    console.log(response);  // Vérifie la réponse du serveur
    if (!response.ok) {
      throw new Error('Erreur lors de la récupération des utilisateurs');
    }
    
    const data = await response.json();
    console.log(data);  // Vérifie la structure de data

    // Vérifie si data contient un tableau d'utilisateurs
    if (data.data && Array.isArray(data.data)) {
      // Met à jour le tableau names avec les utilisateurs récupérés
      names.splice(0, names.length, ...data.data.map(user => `${user.username}, ${user.email}`));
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

function update() {
  if (hasValidInput() && selected.value) {
    const i = names.indexOf(selected.value)
    names[i] = selected.value = `${last.value}, ${first.value}`
  }
}

function del() {
  if (selected.value) {
    const i = names.indexOf(selected.value)
    names.splice(i, 1)
    selected.value = first.value = last.value = ''
  }
}

function hasValidInput() {
  return first.value.trim() && last.value.trim()
}

onMounted(() => {
  fetchUsers()
})
</script>

<template>
    <div class="User">
  <div><input v-model="prefix" placeholder="Filter prefix"></div>

  <select size="5" v-model="selected">
    <option v-for="name in filteredNames" :key="name">{{ name }}</option>
  </select>

  <label>Username : <input v-model="first"></label>
  <label>email : <input v-model="last"></label>

  <div class="buttons">
    <button @click="create">Créer</button>
    <button @click="update">Mettre à jour</button>
    <button @click="del">Supprimer</button>
  </div></div>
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