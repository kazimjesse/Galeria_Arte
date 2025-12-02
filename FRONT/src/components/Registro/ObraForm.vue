<template>
  <v-container>
    <v-form ref="formRef">
      <!-- Campos base -->
      <v-row>
        <v-col cols="6">
          <v-text-field
            v-model="obra.form.anio"
            label="Año"
            type="number"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="6">
          <v-text-field
            v-model="obra.form.origen"
            label="Origen"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="6">
          <v-text-field
            v-model="obra.form.descripcion"
            label="Descripción"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="6">
          <v-text-field
            v-model="obra.form.material"
            label="Material"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="6">
          <v-text-field
            v-model="obra.form.estilo"
            label="Estilo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="6">
          <v-select
            v-model="obra.form.id_artista"
            :items="obra.artistas"
            item-title="NOMBRE"
            item-value="id"
            label="Artista"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Sub‑tipo -->
        <v-col cols="12" md="6">
          <v-select
            v-model="obra.form.subTipo"
            :items="obra.subTipos"
            label="Tipo de Obra"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Campos dinámicos según subTipo -->
        <v-col cols="12" md="6">
          <component :is="subComponent" v-model="obra.form.datoSub" />
        </v-col>

        <!-- Restaurador -->
        <v-col cols="12" md="6">
          <v-select
            v-model="obra.form.restaurador"
            :items="obra.restauradores"
            item-title="NOMBRE"
            item-value="cedula"
            label="Restaurador"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Exhibición -->
        <v-col cols="12" md="6">
          <v-select
            v-model="obra.form.exhibicion"
            :items="obra.exhibiciones"
            item-title="NOMBRE"
            item-value="codigo"
            label="Exhibición"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
      </v-row>

      <v-btn color="primary" @click="onSubmit">Crear Obra</v-btn>
    </v-form>
  </v-container>
</template>

<script setup>
import { computed, onMounted, ref } from "vue";
import { useObraStore } from "../../stores/ObraStore";

// Importa los sub‑formularios
import PinturaForm from "./subformObra/PinturaForm.vue";
import EsculturaForm from "./subformObra/EsculturaForm.vue";
import EstatuaForm from "./subformObra/EstatuaForm.vue";
import OtroForm from "./subformObra/OtroForm.vue";

const obra = useObraStore();
const formRef = ref(null);

onMounted(obra.loadSelects);

// Computed para componente dinámico
const subComponent = computed(() => {
  switch (obra.form.subTipo) {
    case "PINTURA":
      return PinturaForm;
    case "ESCULTURA":
      return EsculturaForm;
    case "ESTATUA":
      return EstatuaForm;
    case "OTRO":
      return OtroForm;
  }
});

async function onSubmit() {
  try {
    await formRef.value.validate();
    await obra.submitForm();
    alert("Obra creada");
  } catch (err) {
    alert(err.message);
  }
}
</script>
