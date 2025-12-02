<template>
  <Navbar />
  <v-container
    fluid
    class="d-flex justify-center align-center"
    style="height: 100vh"
  >
    <v-card
      class="pa-8"
      max-width="700px"
      min-width="400px"
      elevation="4"
      border="border-md"
    >
      <!-- Título -->
      <v-card-title class="text-center" tag="h1">Iniciar Sesión</v-card-title>

      <!-- Formulario -->
      <v-form>
        <v-text-field
          v-model="username"
          label="Usuario"
          variant="outlined"
          base-color="primary"
          bg-color="white"
          prepend-icon="mdi-account"
          class="mb-4"
        />

        <v-text-field
          v-model="password"
          label="Contraseña"
          variant="outlined"
          base-color="primary"
          bg-color="white"
          type="password"
          prepend-icon="mdi-lock"
          class="mb-6"
        />

        <v-btn block color="primary" variant="flat" @click="handleLogin">
          Iniciar Sesión
        </v-btn>
      </v-form>
    </v-card>
  </v-container>
  <Footer  />
</template>

<script setup>
import { ref } from "vue";
import { useRouter } from "vue-router";
import { useAuthStore } from "../stores/useAuthStore"; // Ajusta la ruta
import Navbar from "../components/Global/Navbar.vue";
import Footer from "../components/Global/Footer.vue";

const username = ref("");
const password = ref("");
const router = useRouter();
const authStore = useAuthStore();

async function handleLogin() {
  try {
    await authStore.login(username.value, password.value);
    router.push("/");
  } catch (error) {
    alert(error.message);
  }
}
</script>
