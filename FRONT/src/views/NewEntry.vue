<template>
    <Navbar/>
  <v-main>
    <section>
      <v-container class="py-8">
        <!-- Título -->
        <v-row justify="center" class="mb-6">
          <v-col cols="12" md="8" class="text-center">
            <h1 class="text-h4 font-weight-bold">Nuevo Registro</h1>
          </v-col>
        </v-row>

        <!-- Select -->
        <v-row class="mb-4">
          <v-col cols="12" md="4" class="mx-auto" >
            <v-select
              v-model="searchStore.selectedOption"
              :items="searchStore.options"
              label="Seleccione una opción"
              base-color="primary"
              bg-color="white"
              variant="outlined"
              
              color="primary"
            />
          </v-col>
        </v-row>

        <!-- Formulario -->
        <ObraForm v-if="searchStore.selectedOption=='Obra de Arte'" />
        <MuseoForm v-if="searchStore.selectedOption=='Museo'" />
        <ArtistaForm v-if="searchStore.selectedOption=='Artista'" />
        <RestauradorForm v-if="searchStore.selectedOption=='Restaurador'" />
        <EmpleadoForm v-if="searchStore.selectedOption=='Empleado'" />


      </v-container>
    </section>
  </v-main>
  <Footer />
</template>

<script setup>
import Navbar from '../components/Global/Navbar.vue';
import Footer from '../components/Global/Footer.vue';
import ObraForm from '../components/Registro/ObraForm.vue';
import { useSearchStore } from "../stores/SearchStore";
import MuseoForm from '../components/Registro/MuseoForm.vue';
import RestauradorForm from '../components/Registro/RestauradorForm.vue';
import ArtistaForm from '../components/Registro/ArtistaForm.vue';
import EmpleadoForm from '../components/Registro/EmpleadoForm.vue';
const searchStore = useSearchStore();
</script>


