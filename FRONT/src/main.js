import { createApp } from 'vue'
import './style.css'
import App from './App.vue'

import { createPinia } from 'pinia'
import router from './router'
import vuetify from './plugins/vuetify'

const app = createApp(App)
const pinia = createPinia()

app.use(pinia)
app.use(router)
app.use(vuetify)

router.afterEach((to) => {
  const defaultTitle = 'Mi Museo';  // Si una ruta no tiene title, usa este
  document.title = to.meta.title || defaultTitle;
});

app.mount('#app')
