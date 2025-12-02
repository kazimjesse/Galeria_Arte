<template>
    
      <v-app-bar app color="primary" dark>
        
        <v-toolbar-title>
        
          <img src="../../assets/logo.svg"
        alt="Logo del museo"
          height="50px"
        
        >
        </v-toolbar-title>
        <v-spacer></v-spacer>
        <v-btn
    icon
    variant="text"
    href="https://twitter.com/"
    target="_blank"
    aria-label="Twitter"
  ><v-icon>mdi-twitter</v-icon>
  </v-btn>
   <v-btn
    icon
    variant="text"
    href="https://facebook.com/"
    target="_blank"
    aria-label="Facebook"
  >
    <v-icon>mdi-facebook</v-icon>
  </v-btn>
  <v-btn
    icon
    variant="text"
    href="https://www.google.com/"
    target="_blank"
    aria-label="Buscar en Google"
  >
    <v-icon>mdi-magnify</v-icon>
  </v-btn>

        <v-btn v-if="!store.user" to="/" text>Inicio</v-btn>
        <v-btn v-if="store.user" to="/welcome" text>Inicio</v-btn>
        <v-btn to="/search" text>Búsqueda</v-btn>
        <v-btn to="/about-us" text v-if="!store.user">Sobre Nosotros</v-btn>
        <v-btn to="/new-entry" v-if="store.user" text>Registro</v-btn>
        <v-btn v-if="!store.user" to="/login" color="accent" variant="flat" class="font-weight-bold">Iniciar Sesión</v-btn>
        <v-btn v-if="store.user" to="/login" color="accent" variant="flat" @click="store.logout" class="font-weight-bold">Cerrar Sesión</v-btn>
      </v-app-bar>
      
     
    

</template>

<script setup>
import { ref, onMounted } from 'vue';
import { useAuthStore } from '../../stores/useAuthStore'



const store = useAuthStore()
const drawer = ref(false)



onMounted(() => store.cargarUsuarioGuardado());
</script>
