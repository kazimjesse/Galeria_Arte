<template>
  <Navbar />
  <v-main>
    <v-container class="mb-4">
      <v-row align="center" class="mb-4">
        <!-- Barra de búsqueda -->
        <v-col cols="12" md="8">
          <v-text-field
            v-model="searchStore.searchQuery"
            label="Buscar..."
            variant="outlined"
            base-color="primary"
            bg-color="white"
            prepend-inner-icon="mdi-magnify"
            clearable
            @input="searchStore.fetchResults"
          />
        </v-col>

        <!-- Select -->
        <v-col cols="12" md="4">
          <v-select
            v-model="searchStore.selectedOption"
            :items="searchStore.filteredOptions"
            label="Categoría"
            variant="outlined"
            base-color="primary"
            bg-color="white"
            @update:modelValue="searchStore.fetchResults"
          />
        </v-col>
      </v-row>

      <!-- Resultados -->
      <v-row>
        <v-col
          v-for="item in searchStore.results"
          :key="item.ID || item.id"
          cols="12"
          md="4"
        >
          <v-card>
            <v-card-title>{{ item.TITLE || item.title }}</v-card-title>
            <!--v-card-text>{{ item.DESCRIPTION || item.description }}</!--v-card-text-->
            <v-card-text>
              <div
                v-for="(word, idx) in item.descriptionParts"
                :key="idx"
                style="display: block"
              >
                {{ word }}
              </div>
            </v-card-text>
            <v-card-actions>
              <!-- Ver detalles: tabla + id -->
              <v-btn
                text
                @click="
                  $router.push(
                    `/detalle/${searchStore.selectedOption}/${
                      item.ID || item.id
                    }`
                  )
                "
              >
                Ver detalles
              </v-btn>
            </v-card-actions>
          </v-card>
        </v-col>
      </v-row>
    </v-container>
  </v-main>
  <Footer />
</template>

<script setup>
import Navbar from "../components/Global/Navbar.vue";
import Footer from "../components/Global/Footer.vue";
import { useSearchStore } from "../stores/SearchStore";
import { onMounted } from "vue";

const searchStore = useSearchStore();

onMounted(() => {
  searchStore.fetchResults();
});
</script>
