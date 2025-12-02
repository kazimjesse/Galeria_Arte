<template>
  <v-sheet id="features" class="text-center py-16">
    <div class="text-h4 font-weight-medium">
      ¡Visita todas nuestras posibilidades!
    </div>

    <v-container>
      <v-row>
        <v-col
          v-for="item in features"
          :key="item.title"
          class="d-flex ga-5 pa-5 text-left"
          cols="12"
          md="4"
        >
          <div class="mt-2">
            <v-img :src="item.icon" width="40" />
          </div>

          <div>
            <div class="text-h6 font-weight-bold">
              {{ item.title }}
            </div>

            <div class="text-body-1 text-medium-emphasis mt-2">
              {{ item.description }}
            </div>
          </div>
        </v-col>
      </v-row>
    </v-container>
  </v-sheet>
</template>

<script setup>
  const features = [
    {
      icon: 'https://i.pinimg.com/originals/88/86/87/888687a019f18ce4e1ce12d74e3c9559.jpg',
      title: 'Conoce a nuestros restauradores',
      description:
        'Artistas dedicados a mantener estas obras llenas de historia, manteniendo el legado de nuestra humanidad.',
    },
    {
      icon: 'https://i.pinimg.com/736x/31/4c/0f/314c0f2c714951a466580d34edaea123.jpg',
      title: 'Visita todas nuestras locaciones',
      description:
        'Tu curiosidad no solo debe limitarse a una locación.',
    },
    {
      icon: 'https://i.pinimg.com/236x/22/78/6f/22786f4a7b21f3f4ffe2e24895707bd9.jpg',
      title: '¿Eres artista?',
      description:
        'Únete a nosotros, nos comprometemos a mostrarle al mundo tu creatividad para que dejes tu huella. ¡Registrate!',
    },
  ]
</script>
