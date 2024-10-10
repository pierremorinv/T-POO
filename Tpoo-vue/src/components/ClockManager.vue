<script>
export default {
  data() {
    return {
      currentTime: this.getCurrentTime(), // Heure actuelle
      startDateTime: null, // Vérifie si on est dans une période de travail
      clockedIn: false, // Statut de pointage
      logs: [] // Historique des pointages
    };
  },
  methods: {
    getCurrentTime() {
      const date = new Date();
      return date.toLocaleTimeString();
    },
    clockIn() {
      const time = this.getCurrentTime();
      this.logs.push({ action: 'Entrée', time: time, timestamp: Date.now() });
      this.clockedIn = true;
      this.startDateTime = time;
    },
    clockOut() {
      const time = this.getCurrentTime();
      this.logs.push({ action: 'Sortie', time: time, timestamp: Date.now() });
      this.clockedIn = false;
      this.startDateTime = null;
    },
  },
  mounted() {
    // Mise à jour de l'heure actuelle toutes les secondes
    setInterval(() => {
      this.currentTime = this.getCurrentTime();
    }, 1000);
  }
};
</script>

<template>
  <div class="time-tracker">
    <h1 class="green">CLOCK MANAGER</h1>

    <!-- Affichage de l'heure actuelle -->
    <div class="current-time">
      <p>{{ currentTime }}</p>
    </div>

    <!-- Boutons d'entrée et de sortie -->
    <div class="buttons">
      <button @click="clockIn" :disabled="clockedIn">Entrer</button>
      <button @click="clockOut" :disabled="!clockedIn">Sortir</button>
    </div>

    <!-- Historique des pointages -->
    <div class="log">
      <h2>Historique des pointages</h2>
      <ul>
        <li v-for="log in logs" :key="log.timestamp">
          {{ log.action }} à {{ log.time }}
        </li>
      </ul>
    </div>
  </div>
</template>

<style scoped>
.time-tracker {
  text-align: center;
  font-family: Arial, sans-serif;
}

.current-time {
  font-size: 2em;
  margin: 20px 0;
}

.buttons {
  margin: 20px 0;
}

button {
  margin: 0 10px;
  padding: 10px 20px;
  font-size: 1em;
}

.log {
  margin-top: 20px;
}

.log ul {
  list-style-type: none;
  padding: 0;
}

.log li {
  margin: 5px 0;
}
</style>