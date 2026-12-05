import { copyFileSync, existsSync, readFileSync, readdirSync, rmSync, writeFileSync } from 'node:fs';
import { join, resolve } from 'node:path';

const output = resolve('build/jaspr');
const siteUrl = (process.env.SITE_URL || 'https://nutritionist.example.com').replace(/\/+$/, '');
const basePath = `/${(process.env.BASE_PATH || '/').replace(/^\/+|\/+$/g, '')}/`.replace(/^\/\/$/, '/');

if (!existsSync(output)) {
  throw new Error(`Build output not found: ${output}`);
}

const pages = [
  { path: '/', changefreq: 'weekly', priority: '1.0' },
  { path: '/about', changefreq: 'monthly', priority: '0.8' },
  { path: '/team', changefreq: 'monthly', priority: '0.7' },
  { path: '/process', changefreq: 'monthly', priority: '0.8' },
  { path: '/pricing', changefreq: 'monthly', priority: '0.9' },
  { path: '/blog', changefreq: 'weekly', priority: '0.8' },
  { path: '/contact-us', changefreq: 'monthly', priority: '0.7' },
];

const blogSlugs = [
  '10-effective-strategies-for-sustainable-weight-loss',
  'role-of-portion-control-in-weight-management',
  'understanding-emotional-eating',
  'staying-motivated-on-your-weight-loss-journey',
  'benefits-of-a-plant-based-diet',
  'understanding-macronutrients',
  'cardio-vs-strength-training',
  'building-a-home-workout-routine',
  'developing-a-positive-body-image',
  'overcoming-self-sabotage',
  'healthy-flavorful-lunch-ideas',
  'nutritious-dinner-recipes-for-weight-loss',
];

const blogPages = blogSlugs.map((slug) => ({
  path: `/blog/${slug}`,
  changefreq: 'monthly',
  priority: '0.6',
}));

const allPages = [...pages, ...blogPages];


const lastmod = new Date().toISOString().slice(0, 10);
const urls = allPages
  .map(
    ({ path, changefreq, priority }) => `  <url>
    <loc>${siteUrl}${path}</loc>
    <lastmod>${lastmod}</lastmod>
    <changefreq>${changefreq}</changefreq>
    <priority>${priority}</priority>
  </url>`,
  )
  .join('\n');

writeFileSync(
  join(output, 'sitemap.xml'),
  `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${urls}
</urlset>
`,
);

writeFileSync(
  join(output, 'robots.txt'),
  `User-agent: *
Allow: /
Disallow: /404

Sitemap: ${siteUrl}/sitemap.xml
`,
);

const notFoundPage = join(output, '404', 'index.html');
if (existsSync(notFoundPage)) {
  copyFileSync(notFoundPage, join(output, '404.html'));
}

if (basePath !== '/') {
  for (const file of readdirSync(output, { recursive: true })) {
    if (!file.endsWith('.html') && !file.endsWith('.css')) continue;
    const path = join(output, file);
    const content = readFileSync(path, 'utf8');
    if (file.endsWith('.html')) {
      const baseTag = content.match(/<base\b[^>]*>/)?.[0] ?? '';
      let rewritten = content
        .replace(/<base\b[^>]*>/g, '__BASE_TAG__')
        .replace(/href="\/(?!\/)/g, `href="${basePath}`)
        .replace(/src="\/(?!\/)/g, `src="${basePath}`)
        .replace(/poster="\/(?!\/)/g, `poster="${basePath}`);
      rewritten = rewritten.replace(/__BASE_TAG__/g, baseTag);
      writeFileSync(path, rewritten);
    } else {
      writeFileSync(path, content.replace(/url\(\/(?!\/)/g, `url(${basePath}`));
    }
  }
}

// These are build-time sources, not deployable assets.
for (const file of ['styles.tw.css', 'css/component.tw.css', 'css/widget.tw.css']) {
  rmSync(join(output, file), { force: true });
}

// Dart dev-compiler helpers copied by build_web_compilers are not used at runtime.
rmSync(join(output, 'packages'), { recursive: true, force: true });

// GitHub Pages should serve files as-is, not run Jekyll.
writeFileSync(join(output, '.nojekyll'), '');

console.log(`Generated sitemap.xml, robots.txt, and 404.html in ${output}`);
