import 'vuetify/styles'
import { createVuetify } from 'vuetify'
import { aliases, mdi } from 'vuetify/iconsets/mdi'
import * as components from 'vuetify/components'
import * as directives from 'vuetify/directives'

export default createVuetify({
    directives,
    components,
  theme: {
    defaultTheme: 'museumTheme',
    themes: {
      museumTheme: {
        dark: false,
        colors: {
          background: '#F5F5F3',
          surface: '#FFFFFF',
          primary: '#4A6C6F',
          primaryDarken: '#365052',
          secondary: '#9CA3AF',
          accent: '#C9A66B',
          navbar: '#1C1C1C',
          footer: '#1C1C1C',
          'on-primary': '#FFFFFF',
          'on-secondary': '#1C1C1C',
          'on-surface': '#1C1C1C',
          'on-accent': '#FFFFFF',
          border: '#D1D5DB',
          muted: '#4B5563',
        },
      },
    },
  },
  icons: {
    defaultSet: 'mdi',
    aliases,
    sets: { mdi },
  },
})
