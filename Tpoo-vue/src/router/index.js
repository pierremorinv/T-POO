import { createRouter, createWebHashHistory, Router } from 'vue-router'
import ChartManager from '@/components/ChartManager.vue'
import Auth from "@/components/Auth.vue";

const router = createRouter({
  history: createWebHashHistory(),
  routes: [
    {
      path: '/sign_in',
      name: 'sign_in',
      component: Auth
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
      path: '/workingTimes/:userId',
      name: 'workingTimes',
      component: () => import('../components/WorkingTimes.vue'),
      meta: { requiresAuth: true }
    },
    {
      path: '/clock/:userId',
      name: 'ClockManager',
      component: () => import('../components/ClockManager.vue'),
        meta: { requiresAuth: true }
    },
    {
      path: '/LoginForm',
      name: 'LoginForm',
      component: () => import('../components/LoginForm.vue')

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
