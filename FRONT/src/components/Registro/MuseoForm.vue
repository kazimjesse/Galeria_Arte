<template>
  <v-container>
    <v-form ref="formRef">
      <v-row>
        <v-col cols="12" md="6">
          <!-- Ahora apuntamos a museo.form.nombre -->
          <v-text-field
            v-model="museo.form.nombre"
            label="Nombre"
            required
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.correo"
            label="Correo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model.number="museo.form.anio_fundacion"
            label="Año Fundación"
            type="number"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.telefono"
            label="Teléfono"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.ubicacion"
            label="Ubicación"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.provincia"
            label="Provincia"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.distrito"
            label="Distrito"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="6">
          <v-text-field
            v-model="museo.form.corregimiento"
            label="Corregimiento"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
      </v-row>
      <v-btn color="primary" @click="onSubmit">Crear Museo</v-btn>
    </v-form>
  </v-container>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { useMuseoStore } from "../../stores/MuseoStore";

const museo = useMuseoStore();
const formRef = ref(null);

// Inicializa el formulario al montar el componente
onMounted(() => {
  museo.resetForm();
});

async function onSubmit() {
  try {
    // valida el formulario (si tienes reglas de validación)
    if (formRef.value) {
      await formRef.value.validate();
    }
    // llama al store para enviar
    await museo.submitForm();
    alert("Museo creado correctamente");
    museo.resetForm();
  } catch (err) {
    alert(err.message);
  }
}
</script>
