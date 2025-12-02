import { defineStore } from 'pinia';

export const useEmpleadoStore = defineStore('empleado', {
  state: () => ({
    form: {
      cedula: '',
      nombre: '',
      correo: '',
      ubicacion: '',
      provincia: '',
      distrito: '',
      corregimiento: '',
      id_museo: null,
      cargo: '',
      telefonos: ['']   // Array con al menos un campo
    },
    museos: []          // para poblar el select
  }),

  actions: {
    resetForm() {
      this.form = {
        cedula: '',
        nombre: '',
        correo: '',
        ubicacion: '',
        provincia: '',
        distrito: '',
        corregimiento: '',
        id_museo: null,
        cargo: '',
        telefonos: ['']
      };
    },

    async loadMuseos() {
      const res = await fetch('http://localhost:3000/api/empleados/museos');
      if (res.ok) {
        this.museos = await res.json();
      }
    },

    addTelefonoField() {
      this.form.telefonos.push('');
    },
    removeTelefonoField(idx) {
      this.form.telefonos.splice(idx, 1);
    },

    async submitForm() {
      // Convierte a tipos adecuados
      const payload = {
        ...this.form,
        cedula: Number(this.form.cedula),
        id_museo: Number(this.form.id_museo),
        telefonos: this.form.telefonos.filter(t => t.trim() !== '')
      };
      const res = await fetch('http://localhost:3000/api/empleados', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
      });
      const text = await res.text();
      if (!res.ok) throw new Error(text);
      try { return JSON.parse(text); } catch { return text; }
    }
  }
});
