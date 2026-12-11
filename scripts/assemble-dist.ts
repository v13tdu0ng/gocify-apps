import { existsSync, mkdirSync, readdirSync, readFileSync, writeFileSync } from 'node:fs'
import { dirname, join } from 'node:path'
import { fileURLToPath } from 'node:url'
import {
  filterSafeSlugs,
  formatPolicyDate,
  policyTextOrFallback,
  resolveHomePolicy,
  routeOutputFiles,
} from '../src/lib/apps.ts'
import { renderHomePolicyHtml } from '../src/lib/render-policy.ts'
import { SITE_BASE } from '../src/lib/site.ts'
import { ticTacToe } from '../src/lib/tic-tac-toe.ts'
import {
  applySocialPreview,
  homePreview,
  previewForOutput,
  privacyPreview,
  renderSocialPreviewTags,
  type PreviewApp,
} from '../src/lib/social-preview.ts'

const root = join(dirname(fileURLToPath(import.meta.url)), '..')

loadEnv(join(root, '.env'))

const fallbackEn = readFileSync(join(root, 'content/gba-pocket-policy.en.md'), 'utf8')
const fallbackVi = readFileSync(join(root, 'content/gba-pocket-policy.vi.md'), 'utf8')
const ticTacToeEn = readFileSync(join(root, 'content/tic-tac-toe-policy.en.md'), 'utf8')
const ticTacToeVi = readFileSync(join(root, 'content/tic-tac-toe-policy.vi.md'), 'utf8')

const remote = await loadPublishedApps()
const home = resolveHomePolicy(remote)
const slugs = filterSafeSlugs(remote.map((app) => app.slug))
const routeSlugs = filterSafeSlugs(
  slugs.length > 0 ? [...new Set([...slugs, ticTacToe.slug])] : ['gba-pocket', ticTacToe.slug],
)

const logoFile = readdirSync(join(root, 'dist/assets')).find(
  (name) => name.startsWith('gocify-logo-') && name.endsWith('.png'),
)
if (!logoFile) throw new Error('Missing GOCIFY logo in dist/assets')

const previewApps: PreviewApp[] = remote.map((app) => ({
  slug: app.slug,
  name: app.name,
  summaryVi: app.summaryVi,
  summaryEn: app.summaryEn,
}))
if (!previewApps.some((app) => app.slug === ticTacToe.slug)) {
  previewApps.push({
    slug: ticTacToe.slug,
    name: ticTacToe.name,
    summaryVi: ticTacToe.summaryVi,
    summaryEn: ticTacToe.summaryEn,
  })
}
const homeSlug = filterSafeSlugs([home?.slug || 'gba-pocket'])[0] || 'gba-pocket'
const homePolicyPreview = privacyPreview(home?.name || 'GBA Pocket', homeSlug)

const html = renderHomePolicyHtml({
  appName: home?.name || 'GBA Pocket',
  updatedOn: home ? formatPolicyDate(home.policyUpdatedOn) : 'August 11, 2026',
  enMarkdown: policyTextOrFallback(home?.privacyEn, fallbackEn),
  viMarkdown: policyTextOrFallback(home?.privacyVi, fallbackVi),
  appsHref: `${SITE_BASE}/`,
  cssHref: `${SITE_BASE}/assets/policy.css`,
  logoHref: `${SITE_BASE}/assets/${logoFile}`,
  faviconHref: `${SITE_BASE}/favicon.png`,
  previewTags: renderSocialPreviewTags(homePolicyPreview, SITE_BASE),
})

const spa = join(root, 'dist/index.html')
if (!existsSync(spa)) {
  throw new Error('Missing dist/index.html. Run vite build first.')
}

const spaHtml = readFileSync(spa, 'utf8')
writeFileSync(spa, applySocialPreview(spaHtml, homePreview(), SITE_BASE))

for (const relativePath of routeOutputFiles(routeSlugs)) {
  const target = join(root, 'dist', relativePath)
  mkdirSync(dirname(target), { recursive: true })
  writeFileSync(target, applySocialPreview(spaHtml, previewForOutput(relativePath, previewApps), SITE_BASE))
}

const policyFile = join(root, 'dist', homeSlug, 'privacy-policy/index.html')
mkdirSync(dirname(policyFile), { recursive: true })
writeFileSync(policyFile, html)

if (routeSlugs.includes(ticTacToe.slug) && homeSlug !== ticTacToe.slug) {
  const published = remote.find((app) => app.slug === ticTacToe.slug)
  const ticPolicy = renderHomePolicyHtml({
    appName: published?.name || ticTacToe.name,
    updatedOn: published ? formatPolicyDate(published.policyUpdatedOn) : formatPolicyDate(ticTacToe.policyUpdatedOn),
    enMarkdown: policyTextOrFallback(published?.privacyEn, ticTacToeEn),
    viMarkdown: policyTextOrFallback(published?.privacyVi, ticTacToeVi),
    appsHref: `${SITE_BASE}/`,
    cssHref: `${SITE_BASE}/assets/policy.css`,
    logoHref: `${SITE_BASE}/assets/${logoFile}`,
    faviconHref: `${SITE_BASE}/favicon.png`,
    previewTags: renderSocialPreviewTags(privacyPreview(published?.name || ticTacToe.name, ticTacToe.slug), SITE_BASE),
  })
  const ticPolicyFile = join(root, 'dist', ticTacToe.slug, 'privacy-policy/index.html')
  mkdirSync(dirname(ticPolicyFile), { recursive: true })
  writeFileSync(ticPolicyFile, ticPolicy)
}

for (const slug of routeSlugs) {
  const target = `${SITE_BASE}/${slug}/privacy-policy/`
  const redirectFile = join(root, 'dist', slug, 'privacy/index.html')
  mkdirSync(dirname(redirectFile), { recursive: true })
  const tags = renderSocialPreviewTags(
    previewForOutput(`${slug}/privacy-policy/index.html`, previewApps),
    SITE_BASE,
  )
  writeFileSync(redirectFile, privacyRedirect(target, tags))
}
mkdirSync(join(root, 'dist/assets'), { recursive: true })
writeFileSync(
  join(root, 'dist/assets/policy.css'),
  `${readFileSync(join(root, 'src/tokens.css'), 'utf8')}\n${readFileSync(join(root, 'src/policy.css'), 'utf8')}`,
)

console.log(`Baked privacy policy for ${home?.name || 'GBA Pocket'} and ${routeSlugs.length} app route(s).`)

function privacyRedirect(target: string, previewTags: string): string {
  const href = target.replace(/&/g, '&amp;').replace(/"/g, '&quot;')
  return `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta http-equiv="refresh" content="0; url=${href}" />
  <link rel="canonical" href="${href}" />
  ${previewTags}
  <title>Privacy Policy</title>
  <script>location.replace(${JSON.stringify(target)})</script>
</head>
<body></body>
</html>
`
}

type RemoteApp = {
  slug: string
  name: string
  summaryVi: string
  summaryEn: string
  privacyEn: string
  privacyVi: string
  policyUpdatedOn: string
  isHomePolicy: boolean
}

function loadEnv(path: string) {
  if (!existsSync(path)) return
  for (const line of readFileSync(path, 'utf8').split('\n')) {
    const trimmed = line.trim()
    if (!trimmed || trimmed.startsWith('#')) continue
    const separator = trimmed.indexOf('=')
    if (separator < 0) continue
    const key = trimmed.slice(0, separator).trim()
    let value = trimmed.slice(separator + 1).trim()
    if (
      (value.startsWith('"') && value.endsWith('"')) ||
      (value.startsWith("'") && value.endsWith("'"))
    ) {
      value = value.slice(1, -1)
    }
    if (!process.env[key]) process.env[key] = value
  }
}

async function loadPublishedApps(): Promise<RemoteApp[]> {
  const url = process.env.VITE_SUPABASE_URL
  const key = process.env.VITE_SUPABASE_ANON_KEY
  if (!url || !key) return []

  const endpoint = new URL('/rest/v1/apps', url)
  endpoint.searchParams.set(
    'select',
    'slug,name,summary_vi,summary_en,privacy_policy_vi,privacy_policy_en,policy_updated_on,is_home_policy',
  )
  endpoint.searchParams.set('is_published', 'eq.true')

  const response = await fetch(endpoint, {
    headers: { apikey: key, Authorization: `Bearer ${key}` },
  })
  if (!response.ok) {
    console.warn(`Supabase responded ${response.status}. Using the bundled GBA Pocket policy.`)
    return []
  }

  const rows = (await response.json()) as Array<{
    slug: string
    name: string
    summary_vi: string
    summary_en: string
    privacy_policy_vi: string
    privacy_policy_en: string
    policy_updated_on: string
    is_home_policy: boolean
  }>

  return rows.map((row) => ({
    slug: row.slug,
    name: row.name,
    summaryVi: row.summary_vi,
    summaryEn: row.summary_en,
    privacyEn: row.privacy_policy_en,
    privacyVi: row.privacy_policy_vi,
    policyUpdatedOn: row.policy_updated_on,
    isHomePolicy: row.is_home_policy,
  }))
}
