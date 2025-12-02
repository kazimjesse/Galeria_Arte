import { createRouter, createWebHistory } from 'vue-router'

import Home from '../views/Home.vue'
import Login from '../views/Login.vue'
import Welcome from '../views/Welcome.vue'
import Search from '../views/Search.vue'
import NewEntry from '../views/NewEntry.vue'
import AboutUs from '../views/AboutUs.vue'
import DetailView from '../views/DetailView.vue';


const routes = [
  { path: '/', name: 'home', component: Home, meta: { title: 'Home' } },
  { path: '/login', name: 'login', component: Login, meta: { title: 'Inicio de Sesión' } },
  { path: '/welcome', name: 'welcome', component: Welcome, meta: { title: 'Bienvenido' } },
  { path: '/search', name: 'search', component: Search, meta: { title: 'Búsqueda' } },
  { path: '/new-entry', name: 'newEntry', component: NewEntry, meta: { title: 'Registro' } },
  { path: '/about-us', name: 'aboutUs', component: AboutUs, meta: { title: 'Sobre Nosotros' } },
  {path: '/detalle/:category/:id', name:'detailView' ,component: DetailView, props: true, meta: { title: 'Detalles' }},
]

export const router = createRouter({
  history: createWebHistory(import.meta.env.BASE_URL),
  routes,
})

export default router
