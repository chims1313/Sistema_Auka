import { defineConfig } from 'astro/config';
import node from '@astrojs/node';

export default defineConfig({
  output: 'server', // Importante para ver cambios de Strapi en tiempo real
  adapter: node({
    mode: 'standalone',
  }),
});