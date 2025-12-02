// stores/useAuthStore.js
import { defineStore } from 'pinia';

export const useAuthStore = defineStore('auth', {
  state: () => ({
    user: null
  }),

  actions: {
    async login(correo, password) {
      try {
        const response = await fetch('http://localhost:3000/api/auth/login', {
          method: 'POST',
          headers: {
            'Content-Type': 'application/json'
          },
          body: JSON.stringify({ correo, password })
        });

        if (!response.ok) {
          throw new Error('Usuario o contraseña incorrectos');
        }

        const data = await response.json();
        console.log('Respuesta del backend:', data);

        // Guarda usuario en el store
        this.user = data.usuario;

        // Guarda usuario en localStorage para persistencia
        localStorage.setItem('usuario', JSON.stringify(data.usuario));

        return true;

      } catch (error) {
        console.error(error);
        throw error; // Lo puedes manejar en el componente
      }
    },

    // Cargar usuario desde localStorage si existe
    cargarUsuarioGuardado() {
      const savedUser = localStorage.getItem('usuario');
      if (savedUser) {
        this.user = JSON.parse(savedUser);
      }
    },

    logout() {
      this.user = null;
      localStorage.removeItem('usuario');
    }
  }
});
