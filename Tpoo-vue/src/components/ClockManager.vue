<script>
import axios from "axios";

export default {
  data() {
    return {
      currentTime: this.getCurrentTime(), // Heure actuelle
      startDateTime: null, // Vérifie si on est dans une période de travail
      clockIn: false, // Statut de pointage
      logs: [], // Historique des pointages
      statut: [], // Statut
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
      const time = current.getHours().toString().padStart(2, '0') + ":" + current.getMinutes().toString().padStart(2, '0') + ":" + current.getSeconds().toString().padStart(2, '0');
      return date + ' ' + time;
    },
    async clock() {
      const userId = this.$route.params.userid;
      const time = this.getCurrentTime();
      const datetime = this.getCurrentDateTime();
      const clock = {time: datetime, status: true};

      try {
        const response = await axios.post(`http://localhost:4000/api/clocks/${userId}`, clock);
        this.message = 'Enregistrement effectué';
        this.error = null;
        if (!this.clockIn) {
          this.logs.push({ action: 'Entrée', time: time, timestamp: Date.now() });
          this.startDateTime = time;
          this.clockIn = true;
        } else {
          this.logs.push({ action: 'Sortie', time: time, timestamp: Date.now() });
          this.startDateTime = null;
          this.clockIn = false;
        }
      } catch (error) {
        console.error("Erreur lors de la requête POST :", error);
        this.error = `Erreur lors de l enregistrement de ${datetime}.`;
        this.message = ''; // Réinitialiser le message
      }
    },
    refresh() {
      if (!this.clockIn) {
        this.statut.push({ action: 'Aucune période de travail en cours' });
      } else {
        const workProgress = this.getCurrentTime() - this.startDateTime;
        this.statut.push({ action: `Temps de travail écoulé, ${workProgress} (début: ${this.startDateTime})`});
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
          this.error = "Erreur lors de la récupération des données.";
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
  <main class="clocking-container">
    <header class="header-wrapper">
      <h1 class="date-display">Mardi 15 Octobre 2024</h1>
      <div class="profile-icon" aria-hidden="true"></div>
    </header>
    <section class="time-display">
      <div class="current-time">{{ currentTime }}</div>
      <div class="buttons">
        <button @click="refresh">Statut</button>
        <button @click="clock">Pointer</button>
      </div>
    </section>
    <div v-if="message" class="message">
      <p>{{ message }}</p>
    </div>
    <div v-if="error" class="error">
      <p>{{ error }}</p>
    </div>

    <div class="log">
      <h2>Statut</h2>
      <ul>
        <li v-for="s in statut">
          {{ s.action }}
        </li>
      </ul>
    </div>
<<<<<<< Updated upstream
    <!-- Historique des pointages -->
=======

>>>>>>> Stashed changes
    <div class="log">
      <h2>Historique des pointages</h2>
      <ul>
        <li v-for="log in logs" :key="log.timestamp">
          {{ log.action }} à {{ log.time }}
        </li>
      </ul>
    </div>
  </main>
</template>

<style scoped>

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
<<<<<<< Updated upstream
</style>
=======

.clocking-container {
  background-color: #181818;
  display: flex;
  flex-direction: column;
  overflow: hidden;
  font-family: Inter, sans-serif;
  color: #fff;
  font-weight: 400;
  line-height: 1;
  padding: 45px 80px 100px;
  align-items: center;
}

.header-wrapper {
  align-self: flex-end;
  display: flex;
  width: 850px;
  max-width: 100%;
  font-size: 32px;
  flex-wrap: wrap;
  justify-content: space-between;
  margin-right: -4px;
}

.date-display {
  align-self: flex-end;
}

.profile-icon {
  background-color: #444;
  border-radius: 50%;
  width: 81px;
  height: 75px;
  margin-left: -4px;
}

.current-time {
  font-size: 128px;
  align-self: center;
  margin-top: 50px;
}

</style>
>>>>>>> Stashed changes
