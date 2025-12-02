import { defineStore } from 'pinia';

export const useRestauradorStore = defineStore('restaurador', {
  state: () => ({
    form: { nombre: '', correo: '', telefono: '' }
  }),
  actions: {
    resetForm() {
      this.form = { nombre: '', correo: '', telefono: '' };
    },
    async submitForm() {
      const payload = { ...this.form };
      const res = await fetch('http://localhost:3000/api/restauradores', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
      });
      const text = await res.text();
      if (!res.ok) throw new Error(text);
      // si devolvió JSON
      try { return JSON.parse(text); } catch { return text; }
    }
  }
});
