import { defineStore } from 'pinia';
import { useAuthStore } from './useAuthStore';

export const useSearchStore = defineStore('search', {
  state: () => ({
    searchQuery: '',
    selectedOption: 'Museo',
    options: ['Museo','Obra de Arte','Empleado','Restaurador','Artista'],
    results: [],        // lista de items
    details: {}         // detalle de un solo item
  }),
  getters: {
    filteredOptions(state) {
      const auth = useAuthStore();
      return auth.user 
        ? state.options 
        : state.options.filter(o => o !== 'Empleado');
    }
  },
  actions: {
    async fetchResults() {
      const category = this.selectedOption;
      if (!category) return;

      const url = new URL('http://localhost:3000/api/search');
      url.searchParams.set('category', category);
      url.searchParams.set('q', this.searchQuery);

      try {
        const res = await fetch(url);
        if (!res.ok) throw new Error('Error de búsqueda');
        const rows = await res.json();

        this.results = rows.map(item => {
          const desc = (item.DESCRIPTION || item.description || '').toString();
          const parts = desc
            .split(',')
            .map(p => p.trim())
            .filter(p => p.length > 0);
          return { ...item, descriptionParts: parts };
        });
      } catch (err) {
        console.error('fetchResults:', err);
        this.results = [];
      }
    },

    // ---------------------------------------------------
    // Nueva acción para cargar un solo registro en detail
    // ---------------------------------------------------
    async fetchDetail(category, id) {
      if (!category || !id) {
        this.details = {};
        return;
      }
      try {
        const res = await fetch(
          `http://localhost:3000/api/search/${encodeURIComponent(category)}/${encodeURIComponent(id)}`
        );
        if (!res.ok) throw new Error('Registro no encontrado');
        this.details = await res.json();
        console.log(this.result)
      } catch (err) {
        console.error('fetchDetail:', err);
        this.details = { error: err.message };
      }
    },

    clearDetail() {
      this.details = {};
    }
  }
});
