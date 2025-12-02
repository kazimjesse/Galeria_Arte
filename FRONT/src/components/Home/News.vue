<template>
  <v-sheet id="work" class="text-center py-16 px-5">
    <v-container class="mb-10">
      <h2 class="text-h4 font-weight-bold mb-6">
          Noticias Relevantes
        </h2>
      <v-row class="align-stretch">
        <v-col v-for="(card, i) in cards" :key="i" cols="12" sm="6" md="4">
          <v-card class="mx-auto" max-width="400" height="600">
            <v-img
              color="surface-variant"
              height="200"
              :src="card.image"
              cover
            >
            </v-img>

            <v-card-item>
              <v-card-title>{{ card.title }}</v-card-title>

              <v-card-subtitle></v-card-subtitle>
            </v-card-item>

            <v-card-text>
              {{ card.description }}
            </v-card-text>
            <v-card-actions>
              <v-btn :href="card.enlace" target="_blank"> VER MÁS </v-btn>
            </v-card-actions>
          </v-card>
        </v-col>
      </v-row>
    </v-container>

    <!-- Sección 2: Video -->
    <div class="video-section">
      <h2 class="text-h4 font-weight-bold mb-6">
          Cristiano Ronaldo inaugura nuevo museo en Hong Kong
        </h2>
      <v-responsive height="70vh" >
        
        <iframe
          height="100%"
          width="100%"
          src="https://www.youtube.com/embed/pDoSBJfYkIE?si=NGl6mK2nKgl6w_x0"
          title="YouTube video player"
          frameborder="0"
          allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share"
          referrerpolicy="strict-origin-when-cross-origin"
          allowfullscreen
        ></iframe>
      </v-responsive>
    </div>
  </v-sheet>
</template>

<script setup>
const cards = [
  {
    title: "El museo más grande del mundo",
    description:
      "El Gran Museo Egipcio, abrirá oficialmente sus puertas en julio y se perfila como uno de los hitos culturales más importantes del siglo. Con una superficie total de 100 000 metros cuadrados. Este recinto albergará unas 100 000 piezas de arte y objetos históricos de la civilización egipcia.",
    image: "https://e.radio-grpp.io/large/2025/05/26/564756_1748714.webp",
    enlace: "https://rpp.pe/capital/miscelaneas/el-gran-museo-egipcio-abrira-en-julio-la-mayor-apuesta-turistica-y-cultural-del-siglo-xxi-bscapital-noticias-1636348"
  },
  {
    title: "Seis museos para sumergirse en Asturias",
    description:
      "En la montaña astur pervivieron tradiciones, oficios y sectores desaparecidos en otros lugares. A continuación, varias galerías que los recuerdan: desde teitos celtas hasta trenes mineros, pasando por el fenómeno indiano.",
    image:
      "https://imagenes.elpais.com/resizer/v2/6U5M35EOCBC7NJQFFN4DRMAFZA.jpg?auth=05f34736e8a37778f27b90a26168d80b5fb11b01d93c793690a5c7cbf9803d5e&width=1200",
      enlace: "https://elpais.com/elviajero/viajes-paco-nadal/2025-07-09/seis-museos-para-sumergirse-en-el-pasado-de-asturias-de-la-casa-del-marques-de-sargadelos-al-archivo-historico-de-hunosa.html"
  },
  {
    title: "Trump ordena purgar famosos museos.",
    description:
      "El presidente de Estados Unidos, Donald Trump, firmó una orden ejecutiva enfocada en el Instituto Smithsonian, que opera más de 20 museos y centros de investigación visitados por millones de personas cada año en Washington D.C. y la ciudad de Nueva York.",
    image:
      "https://ichef.bbci.co.uk/ace/ws/800/cpsprodpb/1938/live/dca53c30-0bc3-11f0-9028-6b47f4f81c48.jpg.webp",
      enlace: "https://www.bbc.com/mundo/articles/c5y0y0zekd6o"
  },
];
</script>
<style
scoped
>
.v-card-text{
  height: 200px ;
}
.v-card-title{
    white-space: normal;
    height: 90px;
}
</style>