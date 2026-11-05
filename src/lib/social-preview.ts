export const SITE_ORIGIN = 'https://v13tdu0ng.github.io'
export const PREVIEW_IMAGE_PATH = '/og-image.jpg'
export const PREVIEW_IMAGE_WIDTH = 1200
export const PREVIEW_IMAGE_HEIGHT = 630
export const PREVIEW_MARKER = '<!--social-preview-->'

const GBA_POCKET_SUMMARY = 'Trình chơi game cầm tay trên Android. Dữ liệu game nằm trên máy của bạn.'

export type SocialPreview = {
  title: string
  description: string
  path: string
}

export type PreviewApp = {
  slug: string
  name: string
  summaryVi: string
  summaryEn: string
}

export function escapeHtml(value: string): string {
  return value
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
    .replace(/"/g, '&quot;')
}

export function oneLine(value: string): string {
  return value.replace(/\s+/g, ' ').trim()
}

export function absolutePageUrl(siteBase: string, path: string): string {
  const base = siteBase.replace(/\/$/, '')
  const suffix = path.startsWith('/') ? path : `/${path}`
  return `${SITE_ORIGIN}${base}${suffix}`
}

export function homePreview(): SocialPreview {
  return {
    title: 'GOCIFY',
    description: 'Cửa hàng ứng dụng của GOCIFY.',
    path: '/',
  }
}

export function notFoundPreview(): SocialPreview {
  return {
    title: 'GOCIFY',
    description: 'Không thấy trang này.',
    path: '/',
  }
}

export function appPreview(name: string, summary: string, slug: string): SocialPreview {
  const cleanName = oneLine(name) || slug
  return {
    title: cleanName,
    description: oneLine(summary) || `${cleanName} trên GOCIFY.`,
    path: `/${slug}/`,
  }
}

export function privacyPreview(name: string, slug: string): SocialPreview {
  const cleanName = oneLine(name) || slug
  return {
    title: `Chính sách quyền riêng tư — ${cleanName}`,
    description: `Chính sách quyền riêng tư của ${cleanName}.`,
    path: `/${slug}/privacy-policy/`,
  }
}

function describeApp(slug: string, apps: PreviewApp[]): { name: string; summary: string } {
  const app = apps.find((item) => item.slug === slug)
  const name = oneLine(app?.name || '') || (slug === 'gba-pocket' ? 'GBA Pocket' : slug)
  const summary =
    oneLine(app?.summaryVi || '') ||
    oneLine(app?.summaryEn || '') ||
    (slug === 'gba-pocket' ? GBA_POCKET_SUMMARY : `${name} trên GOCIFY.`)
  return { name, summary }
}

export function previewForOutput(relativePath: string, apps: PreviewApp[]): SocialPreview {
  if (relativePath === '404.html') return notFoundPreview()

  const privacy = /^([a-z0-9]+(?:-[a-z0-9]+)*)\/privacy-policy\/index\.html$/.exec(relativePath)
  if (privacy) {
    const { name } = describeApp(privacy[1], apps)
    return privacyPreview(name, privacy[1])
  }

  const detail = /^([a-z0-9]+(?:-[a-z0-9]+)*)\/index\.html$/.exec(relativePath)
  if (detail) {
    const { name, summary } = describeApp(detail[1], apps)
    return appPreview(name, summary, detail[1])
  }

  return homePreview()
}

export function renderSocialPreviewTags(preview: SocialPreview, siteBase: string): string {
  const title = escapeHtml(oneLine(preview.title))
  const description = escapeHtml(oneLine(preview.description))
  const url = escapeHtml(absolutePageUrl(siteBase, preview.path))
  const image = escapeHtml(absolutePageUrl(siteBase, PREVIEW_IMAGE_PATH))

  return [
    `<meta name="description" content="${description}" />`,
    `<meta property="og:type" content="website" />`,
    `<meta property="og:site_name" content="GOCIFY" />`,
    `<meta property="og:locale" content="vi_VN" />`,
    `<meta property="og:title" content="${title}" />`,
    `<meta property="og:description" content="${description}" />`,
    `<meta property="og:url" content="${url}" />`,
    `<meta property="og:image" content="${image}" />`,
    `<meta property="og:image:type" content="image/jpeg" />`,
    `<meta property="og:image:width" content="${PREVIEW_IMAGE_WIDTH}" />`,
    `<meta property="og:image:height" content="${PREVIEW_IMAGE_HEIGHT}" />`,
    `<meta property="og:image:alt" content="GOCIFY" />`,
  ].join('\n  ')
}

export function applySocialPreview(html: string, preview: SocialPreview, siteBase: string): string {
  const title = escapeHtml(oneLine(preview.title))
  const tags = renderSocialPreviewTags(preview, siteBase)
  const withTitle = html.includes('<title>')
    ? html.replace(/<title>[\s\S]*?<\/title>/, `<title>${title}</title>`)
    : html
  if (withTitle.includes(PREVIEW_MARKER)) return withTitle.replace(PREVIEW_MARKER, tags)

  const viewport = /<meta name="viewport"[^>]*>/
  if (viewport.test(withTitle)) return withTitle.replace(viewport, (match) => `${match}\n  ${tags}`)

  const head = withTitle.indexOf('</head>')
  if (head < 0) throw new Error('Missing </head>')
  return `${withTitle.slice(0, head)}  ${tags}\n${withTitle.slice(head)}`
}
