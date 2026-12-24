import { defineCollection, z } from "astro:content"
import { glob } from "astro/loaders";
import { z } from "astro/zod";

const blog = defineCollection({
  loader: glob({ pattern: "**/*.{md,mdx}", base: "./src/content/blog" }),
  schema: z.object({
    title: z.string(),
    authors: z.string().array(),
    date: z.coerce.date(),
    description: z.string().optional(),
    url: z.string().optional(),
    thumbnail: z.string().optional(),
  }),
})

const project = defineCollection({
  loader: glob({ pattern: "**/*.{md,mdx}", base: "./src/content/project" }),
  schema: z.object({
    title: z.string(),
    date: z.coerce.date(),
    description: z.string(),
    url: z.string(),
    thumbnail: z.string(),
    technologies: z.string().array(),
  }),
})

export const collections = {
  blog,
  project,
}
