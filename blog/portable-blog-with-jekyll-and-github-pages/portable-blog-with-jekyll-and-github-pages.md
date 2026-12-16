---
date: 2026-12-16
---

# Simplicity Over Elegance: A Portable Blog You Can Set Up in a Few Hours

*Using Jekyll and GitHub Pages without letting the tool dictate how your content is organized.* This article focuses on 
the method, not a guide on how to configure Jekyll with github-pages.

## 1. Introduction

The idea is to build a blogging system without spending days or relying on online website builders. My content, in my structure, in my control.

Most of us have notes like this already:

```text
My-Notes/
├── rate-limiting/
│   ├── rate-limiting.md
│   ├── comparison-chart.png
├── dynamodb-design-patterns/
│   ├── dynamodb-design-patterns.md
│   └── query-flow.png
└── CAP-theorem/
    └── CAP-theorem.md
```

A folder like this can become a working blog in a few hours. No renaming files, no moving images into some tool's preferred folder. My articles/notes stay exactly as they are on my local disk.

I also want it simple and fast, something that just works. Not a design showcase, not a skill demonstration with all the bells and whistles. No regular administration, no configuration archaeology, no "just one small script to glue things together." A blog built for a writer is a blog that never demands coding sessions, HTML tag spelunking, or shell script debugging. If publishing an article requires a developer hat, the system has already failed.  Just setup and forget. 

All these trace back to a single principle:

> **Simplicity is King.** And like any good monarch, it should rule quietly in the background.  

To achieve this, one simple mantra — which this article is all about:

> **The publishing system adapts to the content — not the other way around.**

## 2. Approach and Ideas

### 2.1 Let's set some ground rules

To keep this simple, I will have only two rules:  

**Rule 1**: **Content is independent of publishing system**: I already have my organization, a folder system and a naming convention. I don't want to change that. I also don't want to add any publishing related data directly into my notes, articles.  An article may describe itself — title, date, description, in the front matter (the short YAML block between two `---` lines at the top of a Markdown file) — but nothing about how or where it gets published lives inside it. And that includes "harmless" automated transformations: a script that reshapes content to fit a tool breaks eventually, or worse, silently half-works, and then I'm the one remembering how things were "supposed" to behave.

**Rule 2**: **Traceability**: changes flow one way. The original Markdown is the single source of truth. Any change needed (a new article, changed sentence, a fixed typo) happens on original Markdown and it is traceable. Everything the system generates is disposable output that is never touched by hand.

### 2.2 What I chose, and why

With these rules in mind, I picked **GitHub Pages** with builtin Jekyll.

- **It's already familiar.** I use GitHub daily, and so do millions of others.
- **Hosting static content is simple.** No servers to run, no monthly invoice for a hobby.
- **Deployment is automated.** Push to a repository, and the site updates, simple.
- **Version control comes free with it.** Every draft, correction, and embarrassing typo is traceable.

Until this blog somehow reaches a million views a month, GitHub Pages is more than enough.

And Jekyll barely needs a pitch: it is built into GitHub Pages, requires almost zero configuration to start, and turns a folder of Markdown into a website. It is the shortest possible path from empty repository to published blog — exactly what Simplicity is King demands.

Now let's put these rules and tools to the test!

## 3. Execution
(config file and layout files I use will be in a part-2 article)
### 3.1 Three pages, four files

The whole blog needs three kinds of pages, and each needs remarkably little:

| Page | What it takes |
|---|---|
| Home — a summary and some information | One Markdown file + one layout file |
| Article listing | One Markdown file + one layout file |
| Each article | The article's own Markdown + one shared template layout |

Colors, fonts, and styling all live in the layout files, so the content files carry nothing but content. Put together, the whole site looks like this:

```text
my-site/
├── README.md   ← home page content
├── articles.md ← a page to list articles
├── blog/       ← url when published (My-Notes folder copied here as is)
│   ├── rate-limiting/
│   │   ├── rate-limiting.md
│   │   └── comparison-chart.png
│   ├── dynamodb-design-patterns/
│   │   ├── dynamodb-design-patterns.md
│   │   └── query-flow.png
│   └── CAP-theorem/
│       └── CAP-theorem.md
├── _layouts/
│   ├── home.html       ← styling for the home page
│   ├── listing.html    ← styling for the article list
│   └── blog.html       ← shared template every article renders through
└── _config.yml
```

The `blog/` directories are copied in verbatim — no renaming, no restructuring. Very straightforward — then I hit the wall. 

### 3.2 Where Jekyll pushed back

Jekyll's "posts" feature is the officially blessed way to run a blog, and it comes with two non-negotiable conventions:

1. **Every post file must be named** `YYYY-MM-DD-my-post-title.md`. Dates in filenames, title-derived slugs, the whole ritual. That breaks Rule 1: my file names are mine, and a publishing system telling me what to call my writing is exactly backwards.

2. **Attachments don't live with their article.** Images are expected in a central assets folder, not beside the Markdown that references them. Also Rule 1: moving them means rewriting every image reference in every article, and it breaks the safe same-name setup — two articles can each have their own `query-flow.png` today precisely because each image lives in its own directory. Flatten those into one shared folder and identical names start colliding. I'd be renaming and re-referencing images forever, to satisfy a folder layout I never wanted.

And here's the thing: all of it *already works*. These articles sit on my local disk right now, each in its own folder with its own images, resolving perfectly. The content is fine. Only Jekyll's expectations aren't.

So I had a choice: bend my content to fit the tool, or bend the tool — a little — to fit my content. I'll admit I spent some time trying to mold the posts feature to my organization. And then I stopped, because a simpler option was sitting there the whole time.

### 3.3 Solution: dropping posts, using pages

The fix was to not fight at all. I gave up on the posts feature entirely and fell back on Jekyll's much more generic **pages** configuration: instead of declaring my articles as "posts" subject to posts conventions, each article is just a plain page — a Markdown file that Jekyll serves wherever it sits, structure and file names untouched.

Jekyll asks only one small thing of a page: which layout to render it with. With a little tweaking of a single template layout — picking up the title, the date, the content — articles render exactly as they should. My directories stay intact, my relative image references resolve as-is, and no file gets renamed or moved.

The publishing system adapted to the content. It just needed to be asked politely.

There was one more thing to solve: sorting. To list articles chronologically, each article needs a date — and since I rejected using dates in filenames, I needed to specify the date somewhere without breaking my rules. The answer is a simple front matter block:

```yaml
---
date: 2026-12-16
---
```
This date is about the article and lives inside it. The title comes from the document's own heading, the layout comes from site configuration, and the URL comes from where the article sits. It also acts as a small ID card at the top of every article. - This also gives me discipline to date my work before shipping it.

The exact tweak — the listing layout, the shared template, the handful of `_config.yml` lines — is a topic for the follow-up article. The important part for now is that it exists: a way to run a blog on stock Jekyll without touching the content at all.

## 4. Summary

A working, simple blogging system, live in about three hours, running on the same files that sit on my local disk. Publishing an article is writing the article and pushing it. That's the whole workflow.

The surprise of this exercise was that the mechanism *specifically designed for blogging* — Jekyll's posts feature — was the part that fought this the hardest. Even the Jekyll maintainers openly acknowledge it as one of the most requested features, with an open issue ([jekyll/jekyll#9730](https://github.com/jekyll/issues/9730)) tracking the exact structure my content already uses.

One deliberate choice: no third-party JavaScript, CSS, themes — just static HTML with no client-side code has a very small attack surface.

The system is done doing its part. The rest is the actual point: keep writing, and keep publishing.

**A publishing system should be replaceable and simple.**
