// src/stores/ObraStore.js
import { defineStore } from 'pinia';

export const useObraStore = defineStore('obra', {
  state: () => ({
    form: {
      anio: null,
      origen: '',
      descripcion: '',
      material: '',
      estilo: '',
      id_artista: null,
      subTipo: 'PINTURA',
      datoSub: {},      // objeto dinámico según subTipo
      restaurador: null,
      exhibicion: null
    },
    subTipos: ['PINTURA','ESCULTURA','ESTATUA','OTRO'],
    restauradores: [],
    exhibiciones: [],
    artistas: []       // opcional si cargas artistas
  }),

  actions: {
    async submitForm() {
  // convierte cadenas a números
  const payload = {
    anio: Number(this.form.anio),
    origen: this.form.origen,
    descripcion: this.form.descripcion,
    material: this.form.material,
    estilo: this.form.estilo,
    id_artista: Number(this.form.id_artista),
    subTipo: this.form.subTipo,
    datoSub:
      this.form.subTipo === 'ESCULTURA'
        ? { 
            altura: Number(this.form.datoSub.altura),
            peso:   Number(this.form.datoSub.peso)
          }
        : this.form.datoSub,
    restaurador: Number(this.form.restaurador),
    exhibicion:  Number(this.form.exhibicion)
  };

  const res = await fetch('http://localhost:3000/api/obra', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(payload)
  });

  if (!res.ok) {
    const err = await res.json();
    throw new Error(err.message || 'Error creando obra');
  }
  return res.json();
},
    // Carga selects al iniciar
    async loadSelects() {
      // Restauradores
      let res = await fetch('http://localhost:3000/api/restauradores');
      this.restauradores = await res.json();
      // Exhibiciones
      res = await fetch('http://localhost:3000/api/exhibiciones');
      this.exhibiciones = await res.json();
      // Artistas (si quieres)
      res = await fetch('http://localhost:3000/api/artistas');
      this.artistas = await res.json();
    },

    // Envía el formulario al backend
    
  }
});
