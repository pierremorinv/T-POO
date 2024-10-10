import { createApp } from 'vue'
import { createPinia } from 'pinia'
import { BButton, BModal } from 'bootstrap-vue-next'
import App from './App.vue'
import router from './router'

import 'bootstrap/dist/css/bootstrap.css'
import 'bootstrap-vue-next/dist/bootstrap-vue-next.css'

import './assets/main.css'
const app = createApp(App)

app.use(createPinia())
app.use(router)

// Register the components individually
app.component('BButton', BButton)
app.component('BModal', BModal)

app.mount('#app')
