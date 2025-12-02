<template>
  <Navbar />

  <v-main>
    <section class="main-img-container">
      <v-img
        src="https://rialta.org/wp-content/uploads/2021/04/Louvre.jpg"
        cover
        gradient="to bottom, rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.5)"
        class="d-flex px-5 align-center justify-center"
      >
        <div class="text-center">
          <h1 class="text-h2 text-white font-weight-bold">
            ¡Bienvenido al la herramienta de gestión del museo!
          </h1>
          <p class="text-h6 text-white">
            Explora la historia, el arte y la cultura.
          </p>
        </div>
      </v-img>
    </section>
  </v-main>

  <Footer />
</template>

<script setup>
import Navbar from "../components/Global/Navbar.vue";
import Footer from "../components/Global/Footer.vue";
</script>
