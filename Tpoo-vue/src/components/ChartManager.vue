<script setup>
import { ref, onMounted } from 'vue'
import { useRoute } from 'vue-router'
import { Bar, Line, Pie, Radar } from 'vue-chartjs'
import {
  Chart as ChartJS,
  Title,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  ArcElement,
  RadialLinearScale
} from 'chart.js'
import axios from 'axios'

ChartJS.register(
  Title,
  Tooltip,
  Legend,
  BarElement,
  CategoryScale,
  LinearScale,
  PointElement,
  LineElement,
  ArcElement,
  RadialLinearScale
)

const chartData = {
  labels: [],
  datasets: [
    {
      label: 'Hours Wworked',
      backgroundColor: '#f87979',
      data: []
    }
  ]
}

const chartOptions = {
  responsive: true,
  maintainAspectRatio: false
}

// Fonction pour fetcher les données (heures travaillées par mois pour un user) depuis le backend
async function fetchWorkingHours() {
  try {
    const response = await axios.get(`http://localhost:4000/api/workingtime/3`)
    const data = response.data.data

    // Calcule les heures travaillées pour chaque enregistrement
    const workingHours = data.map((item) => {
      const start = new Date(item.start)
      const end = new Date(item.end)

      // Calcule la différence en heures
      const hoursWorked = (end - start) / (1000 * 60 * 60) // Milliseconds to hours
      return {
        month: start.toLocaleString('default', { month: 'long' }), // Extraire le mois en format texte
        hoursWorked: hoursWorked
      }
    })

    // Extrait les mois et les heures travaillées pour le graphique
    const months = workingHours.map((item) => item.month)
    const hours = workingHours.map((item) => item.hoursWorked)

    // Met à jour les données du graphique
    chartData.value.labels = months
    chartData.value.datasets[0].data = hours
  } catch (error) {
    console.error('Erreur lors de la récupération des données :', error)
  }
}

// Appel la fonction fetchWorkingHours lorsque le composant est monté
onMounted(() => {
  fetchWorkingHours()
})

const selectedChart = ref('bar')

const route = useRoute()
const userId = route.params.userid
</script>

<template>
  <div>
    <h2>My Chart Manager : {{ userId }}</h2>

    <label for="chart-type">Select Chart Type:</label>
    <select v-model="selectedChart" id="chart-type">
      <option value="bar">Bar Chart</option>
      <option value="line">Line Chart</option>
      <option value="pie">Pie Chart</option>
      <option value="radar">Radar Chart</option>
    </select>

    <div v-if="selectedChart === 'bar'" style="height: 400px">
      <Bar :data="chartData" :options="chartOptions" />
    </div>
    <div v-if="selectedChart === 'line'" style="height: 400px">
      <Line :data="chartData" :options="chartOptions" />
    </div>
    <div v-if="selectedChart === 'pie'" style="height: 400px">
      <Pie :data="chartData" :options="chartOptions" />
    </div>
    <div v-if="selectedChart === 'radar'" style="height: 400px">
      <Radar :data="chartData" :options="chartOptions" />
    </div>
  </div>
</template>
