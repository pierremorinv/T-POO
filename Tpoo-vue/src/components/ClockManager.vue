<script>
import axios from "axios";

export default {
  data() {
    return {
      currentTime: this.getCurrentTime(), // Heure actuelle
      startDateTime: null, // Vérifie si on est dans une période de travail
      clockedIn: false, // Statut de pointage
      logs: [], // Historique des pointages
      clocks: [], // Données
      message: '', // Message d'information
      error: null // Message d'erreur
    };
  },
  methods: {
    getCurrentTime() {
      const date = new Date();
      return date.toLocaleTimeString();
    },
    getCurrentDateTime() {
      const current = new Date();
      const date = current.getFullYear()+'-'+(current.getMonth()+1)+'-'+current.getDate();
      const time = current.getHours() + ":" + current.getMinutes() + ":" + current.getSeconds();
      return date + ' ' + time;
    },
    async clockIn() {
      const userId = this.$route.params.userid;

      const time = this.getCurrentTime();
      const datetime = this.getCurrentDateTime();
      const clock = {time: datetime, status: true};
      try {
        const response = await axios.post(`http://localhost:4000/api/clocks/${userId}`, clock);
        this.message = 'Enregistrement effectué';
        this.error = null;
        this.logs.push({ action: 'Entrée', time: time, timestamp: Date.now() });
        this.clockedIn = true;
        this.startDateTime = time;
      } catch (error) {
        console.error("Erreur lors de la requête POST :", error);
        this.error = `Erreur lors de l enregistrement.`;
        this.message = ''; // Réinitialiser le message
      }
    },
    async clockOut() {
      const userId = this.$route.params.userid;

      const time = this.getCurrentTime();
      const datetime = this.getCurrentDateTime();
      const clock = {time: datetime, status: true};
      try {
        const response = await axios.post(`http://localhost:4000/api/clocks/${userId}`, clock);
        this.message = 'Enregistrement effectué';
        this.error = null;
        this.logs.push({ action: 'Sortie', time: time, timestamp: Date.now() });
        this.clockedIn = false;
        this.startDateTime = null;
      } catch (error) {
        console.error("Erreur lors de la requête POST :", error);
        this.error = `Erreur lors de l enregistrement.`;
        this.message = ''; // Réinitialiser le message
      }
    },
  },
  created() {
    const userId = this.$route.params.userid;

    axios.get(`http://localhost:4000/api/clocks/${userId}`)
        .then(response => {
          this.clocks = response.data;
        })
        .catch(error => {
          console.error("Erreur lors de la récupération des données :", error);
          this.error = "Erreur lors de la récupération des données. L'utilisateur n'existe pas.";
        });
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
    <h2 class="bg-blue">{{ clocks }}</h2>

    <!-- Affichage de l'heure actuelle -->
    <div class="current-time">
      <p>{{ currentTime }}</p>
    </div>

    <!-- Boutons d'entrée et de sortie -->
    <div class="buttons">
      <button @click="clockIn" :disabled="clockedIn">Entrer</button>
      <button @click="clockOut" :disabled="!clockedIn">Sortir</button>
    </div>

    <!-- Messages d'information ou d'erreur -->
    <div v-if="message" class="message">
      <p>{{ message }}</p>
    </div>
    <div v-if="error" class="error">
      <p>{{ error }}</p>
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

.message {
  color: green;
  margin: 10px 0;
}

.error {
  color: red;
  margin: 10px 0;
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
