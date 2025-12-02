<template>
  <v-container>
    <v-form ref="formRef">
      <v-row>
        <!-- Cédula y Nombre -->
        <v-col cols="12" md="4">
          <v-text-field
            v-model.number="store.form.cedula"
            label="Cédula"
            required
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="12" md="8">
          <v-text-field
            v-model="store.form.nombre"
            label="Nombre"
            required
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Correo -->
        <v-col cols="12" md="6">
          <v-text-field
            v-model="store.form.correo"
            label="Correo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Ubicación -->
        <v-col cols="12" md="6">
          <v-text-field
            v-model="store.form.ubicacion"
            label="Ubicación"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Provincia / Distrito / Corregimiento -->
        <v-col cols="4">
          <v-text-field
            v-model="store.form.provincia"
            label="Provincia"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="4">
          <v-text-field
            v-model="store.form.distrito"
            label="Distrito"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>
        <v-col cols="4">
          <v-text-field
            v-model="store.form.corregimiento"
            label="Corregimiento"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Museo Select -->
        <v-col cols="12" md="6">
          <v-select
            v-model="store.form.id_museo"
            :items="store.museos"
            item-title="NOMBRE"
            item-value="ID"
            label="Museo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
            required
          />
        </v-col>

        <!-- Cargo -->
        <v-col cols="12" md="6">
          <v-text-field
            v-model="store.form.cargo"
            label="Cargo"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
        </v-col>

        <!-- Teléfonos dinámicos -->
        <v-col
          cols="12"
          v-for="(tel, idx) in store.form.telefonos"
          :key="idx"
          class="d-flex"
        >
          <v-text-field
            v-model="store.form.telefonos[idx]"
            :label="`Teléfono ${idx + 1}`"
            class="flex-grow-1"
            base-color="primary"
            bg-color="white"
            variant="outlined"
          />
          <v-btn
            icon
            @click="store.removeTelefonoField(idx)"
            v-if="store.form.telefonos.length > 1"
          >
            <v-icon>mdi-minus-circle</v-icon>
          </v-btn>
        </v-col>
        <v-col cols="12">
          <v-btn class="my-3" text @click="store.addTelefonoField">
            <v-icon left>mdi-plus</v-icon> Agregar Teléfono
          </v-btn>
        </v-col>
      </v-row>

      <v-btn color="primary" @click="onSubmit">Crear Empleado</v-btn>
    </v-form>
  </v-container>
</template>

<script setup>
import { ref, onMounted } from "vue";
import { useEmpleadoStore } from "../../stores/EmpleadoStore";

const store = useEmpleadoStore();
const formRef = ref(null);

onMounted(async () => {
  store.resetForm();
  await store.loadMuseos();
});

async function onSubmit() {
  try {
    if (formRef.value) await formRef.value.validate();
    await store.submitForm();
    alert("Empleado creado correctamente");
    store.resetForm();
    await store.loadMuseos();
  } catch (err) {
    alert(err.message);
  }
}
</script>
