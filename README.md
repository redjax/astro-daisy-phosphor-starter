# Astro Template <!-- omit in toc -->

Astro + DaisyUI + Phosphor Icons template. Good for starting new projects

## Table of Contents <!-- omit in toc -->

- [Quick Setup](#quick-setup)
  - [Bootstrap repo \& Astro project](#bootstrap-repo--astro-project)
  - [Run dev server](#run-dev-server)
  - [Base layout, hello page, layout components](#base-layout-hello-page-layout-components)
    - [NavBar component (`src/components/NavBar.astro`)](#navbar-component-srccomponentsnavbarastro)
    - [Footer component (src/components/Footer.astro)](#footer-component-srccomponentsfooterastro)
    - [Base layout (`src/layouts/BaseLayout.astro`)](#base-layout-srclayoutsbaselayoutastro)
    - [HelloWorld component (`src/components/HelloWorld.astro`)](#helloworld-component-srccomponentshelloworldastro)
    - [index page (`src/pages/index.astro`)](#index-page-srcpagesindexastro)
  - [Tailwind v4 + daisyUI (optional)](#tailwind-v4--daisyui-optional)
    - [DaisyUI example components (optional)](#daisyui-example-components-optional)
  - [Phosphor icons (optional)](#phosphor-icons-optional)

## Quick Setup

> [!NOTE]
> You can clone and re-initialize this repository as a new project if you want. Just skip the initial git setup below and do this instead, then start at ["Run dev server"](#run-dev-server):
>
> - `git clone <this repo's URL> new-astro-sitename`
> - `cd new-astro-sitename`
> - `rm -r .git`
> - `git init -b main`
> - `cd site/`
> - Update the `package.json`, change the `name:` from the default.
> - `npx npm-check-updates -u`
> - `npm install`

### Bootstrap repo & Astro project

```shell
mkdir repo-name && cd repo-name
git init -b main

npm create astro@latest site
```

- astro setup choices:
  - template: minimal (empty)
  - install deps: yes
  - init git: no (already done)

- open site dir: `cd site`

- optional: Typescript if not added by the wizard

  ```shell
  npm install typescript
  ```

### Run dev server

```shell
npm run dev
# default URL is: http://localhost:4321
```

- override host/port:

  ```shell
  npm run dev -- --host 0.0.0.0 --port 3000
  ```

### Base layout, hello page, layout components

- Create dirs

  ```shell
  mkdir -p src/{components,layouts,styles}
  ```

- Global CSS (`src/styles/global.css`):

  ```css
  @import "tailwindcss";

  /* Tailwind v4-style plugin config for daisyUI */
  @plugin "daisyui" {
      themes: light --default, dark --prefersdark;
      logs: false;
  }

  /* Global base styles */
  @layer base {
      html {
          @apply scroll-smooth;
      }

      body {
          @apply antialiased bg-base-100 text-base-content;
      }
  }

  /* Simple layout helpers */
  @layer utilities {
      .page-shell {
          @apply min-h-screen flex flex-col;
      }

      .page-main {
          @apply flex-1 py-8;
      }

      .page-container {
          @apply max-w-5xl mx-auto px-4;
      }

      .text-balance {
          text-wrap: balance;
      }
  }

  /* Custom CSS */
  ```

#### NavBar component (`src/components/NavBar.astro`)

```markdown
---
const links = [
  { href: "/", label: "Home" },
  { href: "/about", label: "About" },
];
---

<nav class="navbar bg-base-200 border-b">
  <div class="page-container flex items-center justify-between gap-4">
    <a href="/" class="font-bold text-lg">
      Astro Starter
    </a>

    <ul class="menu menu-horizontal gap-2">
      {links.map((link) => (
        <li>
          <a href={link.href} class="btn btn-ghost btn-sm">
            {link.label}
          </a>
        </li>
      ))}
    </ul>
  </div>
</nav>
```

#### Footer component (src/components/Footer.astro)

```markdown
---
const year = new Date().getFullYear();
---

<footer class="bg-base-200 border-t">
  <div class="page-container py-4 text-sm flex flex-wrap items-center justify-between gap-2">
    <p class="opacity-70">
      © {year} Astro Starter
    </p>
    <p class="opacity-70">
      Built with Astro, Tailwind CSS, daisyUI, and Phosphor Icons.
    </p>
  </div>
</footer>
```

#### Base layout (`src/layouts/BaseLayout.astro`)

```markdown
---
interface Props {
  title?: string;
}

const { title = "Astro Site" } = Astro.props;

import "../styles/global.css";
import NavBar from "../components/NavBar.astro";
import Footer from "../components/Footer.astro";
---

<!doctype html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width" />
    <title>{title}</title>
  </head>

  <body class="page-shell">
    <NavBar />

    <main class="page-main">
      <div class="page-container">
        <slot />
      </div>
    </main>

    <Footer />
  </body>
</html>
```

#### HelloWorld component (`src/components/HelloWorld.astro`)

```markdown
---
interface Props {
  name: string;
}

const { name } = Astro.props;
---

<p class="text-lg">
  Hello {name}!
</p>
```

#### index page (`src/pages/index.astro`)

```markdown
---
import BaseLayout from "../layouts/BaseLayout.astro";
import HelloWorld from "../components/HelloWorld.astro";
---

<BaseLayout title="Home">
  <section class="space-y-6">
    <h1 class="text-3xl font-bold text-balance">Astro Starter</h1>

    <HelloWorld name="Developer" />
  </section>
</BaseLayout>
```

### Tailwind v4 + daisyUI (optional)

- install deps

  ```shell
  npm install tailwindcss @tailwindcss/vite daisyui
  ```

- astro config (Tailwind via Vite plugin only); edit `astro.config.mjs`:

  ```js
  // @ts-check
  import { defineConfig } from "astro/config";
  import tailwindcss from "@tailwindcss/vite";

  export default defineConfig({
    vite: {
      plugins: [tailwindcss()],
    },
    site: "https://example.com",
    trailingSlash: "never",
  });
  ```

- optional: minimal Tailwind content config (`tailwind.config.mjs`):

  ```js
  export default {
    content: ["./src/**/*.{astro,html,js,jsx,ts,tsx,md,mdx}"],
  };
  ```

#### DaisyUI example components (optional)

- `src/components/ExButton.astro`:

  ```markdown
  ---
  interface Props {
    label: string;
  }

  const { label } = Astro.props;
  ---

  <button class="btn btn-primary">
    {label}
  </button>
  ```

- `src/components/ExCard.astro`

  ```markdown
  ---
  interface Props {
    cardTitle: string;
  }

  const { cardTitle } = Astro.props;
  ---

  <div class="card bg-base-200 shadow-xl">
    <div class="card-body">
      <h2 class="card-title">{cardTitle}</h2>

      <slot />
    </div>
  </div>
  ```

- use components in `src/pages/index.astro`:

  ```markdown
  ---
  import BaseLayout from "../layouts/BaseLayout.astro";
  import HelloWorld from "../components/HelloWorld.astro";
  import ExButton from "../components/ExButton.astro";
  import ExCard from "../components/ExCard.astro";
  ---

  <BaseLayout title="Home">
    <section class="space-y-6">
      <h1 class="text-3xl font-bold text-balance">Astro Starter</h1>

      <HelloWorld name="Developer" />

      <ExButton label="Example" />

      <ExCard cardTitle="Test card">
        <p>This is an example card</p>
      </ExCard>
    </section>
  </BaseLayout>
  ```

### Phosphor icons (optional)

- install icon pack

  ```shell
  npm install phosphor-icons-astro
  ```

- example icon component (`src/components/ExIconHouse.astro`):

  ```markdown
  ---
  import { PhHouse } from "phosphor-icons-astro";
  ---

  <PhHouse size={24} weight="duotone" />
  ```

- wire icon into index (`src/pages/index.astro`):

  ```markdown
  ---
  import BaseLayout from "../layouts/BaseLayout.astro";
  import HelloWorld from "../components/HelloWorld.astro";
  import ExButton from "../components/ExButton.astro";
  import ExCard from "../components/ExCard.astro";
  import ExIconHouse from "../components/ExIconHouse.astro";
  ---

  <BaseLayout title="Home">
    <section class="space-y-6">
      <h1 class="text-3xl font-bold text-balance">Astro Starter</h1>

      <HelloWorld name="Developer" />

      <ExButton label="Example" />

      <ExCard cardTitle="Test card">
        <p>This is an example card</p>

        <p class="pt-2">
          <ExIconHouse />
        </p>
      </ExCard>
    </section>
  </BaseLayout>
  ```
