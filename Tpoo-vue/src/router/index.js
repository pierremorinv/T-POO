import { createRouter, createWebHashHistory } from 'vue-router'
import ChartManager from '@/components/ChartManager.vue'
const router = createRouter({
  history: createWebHashHistory(),
  routes: [
    {
      path: '/user',
      name: 'user',
      component: () => import('../components/User.vue')
    },
    {
      path: '/chartManager/:userId',
      name: 'ChartManager',
      component: ChartManager
    },
    {
      path: '/workingTimes/:userId',
      name: 'workingTimes',
      component: () => import('../components/WorkingTimes.vue')
    },
    {
      path: '/clock/:userId',
      name: 'ClockManager',
      component: () => import('../components/ClockManager.vue')
    },
    {
      path: '/LoginForm',
      name: 'LoginForm',
      component: () => import('../components/LoginForm.vue')
    },
    {
      path: '/ticket',
      name: 'ticket',
      component: () => import('../components/Ticket.vue')
    }
  ]
})

export default router
