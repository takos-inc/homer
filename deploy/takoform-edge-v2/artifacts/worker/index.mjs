const DEFAULT_TITLE = "My Dashboard";
const DEFAULT_SUBTITLE = "Hosted on Takosumi";

function readSetting(value, fallback) {
  if (typeof value !== "string") return fallback;
  const trimmed = value.trim();
  return trimmed.length > 0 ? trimmed : fallback;
}

function buildConfigYaml(env) {
  const title = readSetting(env?.SITE_TITLE, DEFAULT_TITLE);
  const subtitle = readSetting(env?.SITE_SUBTITLE, DEFAULT_SUBTITLE);

  return [
    "---",
    `title: ${JSON.stringify(title)}`,
    `subtitle: ${JSON.stringify(subtitle)}`,
    'logo: "logo.png"',
    "header: true",
    "navbar: true",
    'footer: \'<p>Powered by <a href="https://github.com/homer-dashboard/homer" target="_blank" rel="noopener noreferrer">Homer</a> on <a href="https://takosumi.com" target="_blank" rel="noopener noreferrer">Takosumi</a></p>\'',
    'columns: "3"',
    "connectivityCheck: true",
    "defaults:",
    "  layout: columns",
    "  colorTheme: auto",
    'theme: "default"',
    "links:",
    '  - name: "Homer Docs"',
    '    icon: "fas fa-book"',
    '    url: "https://github.com/homer-dashboard/homer/blob/main/docs/configuration.md"',
    '    target: "_blank"',
    '  - name: "GitHub"',
    '    icon: "fab fa-github"',
    '    url: "https://github.com/homer-dashboard/homer"',
    '    target: "_blank"',
    "services:",
    '  - name: "Getting Started"',
    '    icon: "fas fa-compass"',
    "    items:",
    '      - name: "Configuration Guide"',
    '        icon: "fas fa-sliders"',
    '        subtitle: "Learn how to customize cards, themes, and links"',
    '        tag: "docs"',
    '        url: "https://github.com/homer-dashboard/homer/blob/main/docs/configuration.md"',
    '        target: "_blank"',
    '      - name: "Themes & Colors"',
    '        icon: "fas fa-palette"',
    '        subtitle: "Explore built-in themes and light/dark palettes"',
    '        tag: "style"',
    '        url: "https://github.com/homer-dashboard/homer/blob/main/docs/theming.md"',
    '        target: "_blank"',
    '      - name: "Smart Cards"',
    '        icon: "fas fa-bolt"',
    '        subtitle: "Connect live status widgets for self-hosted apps"',
    '        tag: "widgets"',
    '        url: "https://github.com/homer-dashboard/homer/blob/main/docs/customservices.md"',
    '        target: "_blank"',
    '  - name: "Quick Links"',
    '    icon: "fas fa-bookmark"',
    "    items:",
    '      - name: "GitHub"',
    '        icon: "fab fa-github"',
    '        subtitle: "Repositories, issues, and pull requests"',
    '        tag: "dev"',
    '        url: "https://github.com"',
    '        target: "_blank"',
    '      - name: "Wikipedia"',
    '        icon: "fas fa-book-open"',
    '        subtitle: "Free online encyclopedia"',
    '        tag: "reference"',
    '        url: "https://www.wikipedia.org"',
    '        target: "_blank"',
    '      - name: "MDN Web Docs"',
    '        icon: "fas fa-code"',
    '        subtitle: "Web platform and API documentation"',
    '        tag: "dev"',
    '        url: "https://developer.mozilla.org"',
    '        target: "_blank"',
    '  - name: "Icon Libraries"',
    '    icon: "fas fa-icons"',
    "    items:",
    '      - name: "Font Awesome"',
    '        icon: "fab fa-font-awesome"',
    '        subtitle: "Built-in icon classes ready to use in Homer"',
    '        tag: "icons"',
    '        url: "https://fontawesome.com/search?o=r&m=free"',
    '        target: "_blank"',
    '      - name: "Dashboard Icons"',
    '        icon: "fas fa-shapes"',
    '        subtitle: "Community icons for self-hosted services"',
    '        tag: "icons"',
    '        url: "https://dashboardicons.com"',
    '        target: "_blank"',
    "",
  ].join("\n");
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (
      url.pathname === "/assets/config.yml" &&
      (request.method === "GET" || request.method === "HEAD")
    ) {
      const yaml = buildConfigYaml(env);
      return new Response(request.method === "HEAD" ? null : yaml, {
        status: 200,
        headers: {
          "content-type": "application/yaml; charset=utf-8",
          "cache-control": "no-cache",
        },
      });
    }
    if (env?.ASSETS && typeof env.ASSETS.fetch === "function") {
      return env.ASSETS.fetch(request);
    }
    return new Response("Not Found", { status: 404 });
  },
};
