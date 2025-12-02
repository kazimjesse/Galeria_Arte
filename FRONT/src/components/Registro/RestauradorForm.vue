<template>
  <v-container>
    <v-form ref="formRef">
      <v-row>
        <v-col cols="12" md="4">
          <v-text-field
            v-model="store.form.nombre"
            label="Nombre"
            required
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="4">
          <v-text-field
            v-model="store.form.correo"
            label="Correo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="4">
          <v-text-field
            v-model="store.form.telefono"
            label="Teléfono"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
      </v-row>
      <v-btn color="primary" @click="onSubmit">Crear Restaurador</v-btn>
    </v-form>
  </v-container>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { useRestauradorStore } from "../../stores/RestauradorStore";

const store = useRestauradorStore();
const formRef = ref(null);

onMounted(() => store.resetForm());

async function onSubmit() {
  try {
    if (formRef.value) await formRef.value.validate();
    await store.submitForm();
    alert("Restaurador creado");
    store.resetForm();
  } catch (e) {
    alert(e.message);
  }
}
</script>
