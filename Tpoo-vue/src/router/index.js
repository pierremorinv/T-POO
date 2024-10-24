import { createRouter, createWebHistory, Router } from 'vue-router'
import HomeView from '../views/HomeView.vue'
import ChartManager from '@/components/ChartManager.vue'
import Auth from "@/components/Auth.vue";

const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes: [
    {
      path: '/sign_in',
      name: 'sign_in',
      component: Auth
    },
    {
      path: '/',
      name: 'home',
      component: HomeView,
      meta: { requiresAuth: true }
    },
    {
      path: '/about',
      name: 'about',
      component: () => import('../views/AboutView.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/user',
      name: 'user',
      component: () => import('../components/User.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/chartManager/:userId',
      name: 'ChartManager',
      component: ChartManager,
      meta: { requiresAuth: true }
    },
    {
      path: '/workingTimes/',
      name: 'workingTimes',
      component: () => import('../components/WorkingTimes.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/clock/:userId',
      name: 'ClockManager',
      component: () => import('../components/ClockManager.vue'),
      meta: { requiresAuth: true }
    }
  ]
})

router.beforeEach((to, from, next) => {
  const isAuthenticated = !!localStorage.getItem('xsrfToken');
  //const isAdmin = localStorage.getItem('role') === 'Manager';

  if (to.matched.some(record => record.meta.requiresAuth && !isAuthenticated)) {
    next({ path: '/sign_in' });
  //} else if (to.matched.some(record => record.meta.admin && !isAdmin)) {
    //next({ path: '/' });
  } else {
    next();
  }
})

export default router
