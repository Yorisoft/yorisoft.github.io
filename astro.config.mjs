// @ts-check

import tailwindcss from "@tailwindcss/vite"
import { unified } from "@astrojs/markdown-remark"
import remarkDirective from "remark-directive"
import remarkAlert from "remark-github-beta-blockquote-admonitions"
import { defineConfig } from "astro/config"
import react from "@astrojs/react"

export default defineConfig({
  site: "https://blog.yorisoft.dev/",
  vite: {
    plugins: [tailwindcss()],
  },
  markdown: {
    processor: unified({
      remarkPlugins: [remarkDirective, remarkAlert],
    }),
  },
  integrations: [react()],
  compressHTML: true,
})
