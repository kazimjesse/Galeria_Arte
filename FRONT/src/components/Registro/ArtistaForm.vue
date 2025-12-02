<template>
  <v-container>
    <v-form ref="formRef">
      <v-row>
        <v-col cols="12" md="3">
          <v-text-field v-model="store.form.nombre" label="Nombre" required 
          base-color="primary"
          bg-color="white"
          variant="outlined"/>
        </v-col>
        <v-col cols="12" md="3">
          <v-text-field v-model="store.form.pais" label="País" 
          base-color="primary"
          bg-color="white"
          variant="outlined"/>
        </v-col>
        <v-col cols="12" md="3">
          <v-text-field
            v-model="store.form.fecha_nacimiento"
            label="Fecha Nacimiento"
            type="date"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="3">
          <v-text-field v-model="store.form.estilo" label="Estilo" 
          required
          :rules="emailRules"
          base-color="primary"
          bg-color="white"
          variant="outlined"/>
        </v-col>
      </v-row>
      <v-btn color="primary"  @click="onSubmit">Crear Artista</v-btn>
    </v-form>
  </v-container>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useArtistaStore } from '../../stores/ArtistaStore';

const store = useArtistaStore();
const formRef = ref(null);

onMounted(() => store.resetForm());

async function onSubmit() {
  try {
    if (formRef.value) await formRef.value.validate();
    await store.submitForm();
    alert('Artista creado');
    store.resetForm();
  } catch (e) {
    alert(e.message);
  }
}
</script>
