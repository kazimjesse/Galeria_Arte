<template>
  <v-sheet
    id="team"
    class="text-center py-16" 
    color="accent"
    min-height="800"
  >
    <div class="text-h4 font-weight-bold">
      Conoce a Nuestro Equipo
    </div>

    <v-container>
      <v-row>
        <v-col
          v-for="person in team"
          :key="person.name"
          class="pa-5"
          cols="12"
          md="4"
        >
          <v-card
            class="bg-white rounded-t-xl pb-5"
            flat
            height="600"
            width="360"
          >
            <v-img
              class="w-100 rounded-t-xl"
              :src="person.image"
              cover
              height="300"
            />

            <div class="mt-3 text-body-1 font-weight-medium">
              {{ person.name }}
            </div>

            <div class="mt-2 text-grey-lighten-1 font-italic text-body-1">
              {{ person.title }}
            </div>

            <div class="mt-5 text-medium-emphasis mx-5">
              {{ person.description }}
            </div>
          </v-card>
        </v-col>
      </v-row>
    </v-container>
  </v-sheet>
</template>

<script setup>
const team = [
  {
    image: '/src/assets/edward.jpeg',
    name: 'Edward Esteves (20-70-6085)',
    title: 'Ingeniería de Software',
    description:
      'Mi experiencia como desarrollador no ha sido sencilla, pero es una pasión que me motiva a aprender y superarme constantemente.',
  },
  {
    image: '/src/assets/isaac.jpeg',
    name: 'Isaac Bernal (8-1010-39)',
    title: 'Ingeniería de Software',
    description:
      'No tengo mucha experiencia, sin embargo tengo la voluntad de mejorar y tengo la esperanza de que cada proyecto me defina más como desarrollador.',
  },
  {
    image: '/src/assets/lisbeth.jpeg',
    name: 'Lisbeth Magallon (8-1009-2214)',
    title: 'Ingeniería de Software',
    description:
      'He tenido un largo camino de aprendizaje y desarrollo durante el curso sobre mis habilidades para programar',
  },
  {
    image: '/src/assets/felix.jpeg',
    name: 'Felix Beitia (8-1014-968)',
    title: 'Ingeniería de Software',
    description:
      'Soy Félix mi experiencia en programación es muy variada, tengo conocimientos en lenguajes como C# y python en programación estructurada y Javascript con programación en objetos.',
  },
  {
    image: '/src/assets/luis.jpeg',
    name: 'Luis Zhong (8-986-1295)',
    title: 'Ingeniería de Software',
    description:
      'He tenido muy poca experiencia como desarrollador, pero siempre estoy dispuesto a aprender diferentes maneras de aplicación en el área de mi campo',
  },
]
</script>
