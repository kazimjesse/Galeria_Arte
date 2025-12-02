<template>
  <v-footer  color="primary"  class="text-white">
    <v-container>
      <v-row class="text-center">
        <v-col cols="12">
          <h5 class="text-subtitle-1 font-weight-bold">Proyecto Final</h5>
          <small>programación de Software II <br /></small>
          <small>Universidad Tecnológica de Panamá <br /></small>

          <small
            >&copy; {{ new Date().getFullYear() }} Todos los derechos
            reservados</small
          >
        </v-col>
        <v-col cols="4">
          <v-btn variant="text" to="/" class="text-white text-caption">
            Home
          </v-btn>
          </v-col>
          
          <v-col cols="4">
          <v-btn
            variant="text"
            to="/search"
            class="text-white text-caption"
          >
            Buscar
          </v-btn>
          </v-col>
<v-col cols="4">
          <v-btn variant="text" to="/about-us" class="text-white text-caption">
            Sobre Nosotros
          </v-btn>
        </v-col>
      </v-row>
    </v-container>
  </v-footer>
</template>

<script setup>

</script>

<style scoped></style>
