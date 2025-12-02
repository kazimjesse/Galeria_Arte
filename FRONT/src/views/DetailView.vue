<template>
  <Navbar />
  <v-main>
    <section class="detail-container">
      <v-card class="mb-auto" elevation="2" width="500px">
        <v-card-title class="text-h5">
          {{ category }} • ID: {{ id }}
        </v-card-title>

        <v-card-text>
          
          <v-container>
            <v-row>
              <v-col
                cols="6"
                v-for="(value, key) in searchStore.details"
                :key="key"
              >
              <div class="font-weight-bold">{{ key }}</div>
                <div>{{ formatValue(value) }}</div>
              </v-col>
            </v-row>
          </v-container>
        </v-card-text>
      </v-card>
    </section>
  </v-main>
  <Footer />
</template>

<script setup>
import { onMounted } from "vue";
import { useRoute } from "vue-router";
import Navbar from "../components/Global/Navbar.vue";
import Footer from "../components/Global/Footer.vue";
import { useSearchStore } from "../stores/SearchStore";

const route = useRoute();
const searchStore = useSearchStore();

const category = route.params.category;
const id = route.params.id;

// Función para formatear valores (fechas, etc.)
function formatValue(val) {
  if (val instanceof Date) return val.toLocaleDateString();
  if (typeof val === "string" && /^\d{4}-\d{2}-\d{2}/.test(val)) {
    return new Date(val).toLocaleDateString();
  }
  return val;
}

onMounted(() => {
  searchStore.fetchDetail(category, id);
});
</script>
