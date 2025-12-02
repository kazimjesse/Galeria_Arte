import { defineStore } from 'pinia';

export const useArtistaStore = defineStore('artista', {
  state: () => ({
    form: { nombre: '', pais: '', fecha_nacimiento: '', estilo: '' }
  }),
  actions: {
    resetForm() {
      this.form = { nombre: '', pais: '', fecha_nacimiento: '', estilo: '' };
    },
    async submitForm() {
      const payload = { ...this.form };
      const res = await fetch('http://localhost:3000/api/artistas', {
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
