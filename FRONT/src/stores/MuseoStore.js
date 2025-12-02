import { defineStore } from "pinia";

export const useMuseoStore = defineStore("museo", {
  state: () => ({
    form: {
      nombre: "",
      correo: "",
      anio_fundacion: null,
      telefono: "",
      ubicacion: "",
      provincia: "",
      distrito: "",
      corregimiento: "",
    },
  }),

  actions: {
    resetForm() {
      this.form = {
        nombre: "",
        correo: "",
        anio_fundacion: null,
        telefono: "",
        ubicacion: "",
        provincia: "",
        distrito: "",
        corregimiento: "",
      };
    },

    async submitForm() {
      // Prepara el payload (asegúrate de que los números sean Number)
      const payload = {
        nombre: this.form.nombre,
        correo: this.form.correo,
        anio_fundacion: Number(this.form.anio_fundacion),
        telefono: this.form.telefono,
        ubicacion: this.form.ubicacion,
        provincia: this.form.provincia,
        distrito: this.form.distrito,
        corregimiento: this.form.corregimiento,
      };

      const res = await fetch("http://localhost:3000/api/museo", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(payload),
      });

      // Leemos siempre como texto
      const text = await res.text();

      // Si falla, lanzamos el cuerpo (puede ser HTML o JSON)
      if (!res.ok) {
        throw new Error(text);
      }

      // Si tiene formato JSON, lo parseamos; si no, devolvemos el texto
      try {
        return JSON.parse(text);
      } catch {
        return text;
      }
    },
  },
});
