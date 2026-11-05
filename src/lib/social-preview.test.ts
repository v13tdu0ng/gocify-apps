import { describe, expect, test } from 'vitest'
import {
  applySocialPreview,
  previewForOutput,
  renderSocialPreviewTags,
} from './social-preview'

const apps = [
  {
    slug: 'gba-pocket',
    name: 'GBA Pocket',
    summaryVi: 'Tóm tắt tiếng Việt.',
    summaryEn: 'English summary.',
  },
]

describe('renderSocialPreviewTags', () => {
  test('uses an absolute image and escapes the title', () => {
    const tags = renderSocialPreviewTags(
      {
        title: 'GBA & Pocket',
        description: 'Dữ liệu\ntrên máy.',
        path: '/gba-pocket/',
      },
      '/gocify-apps',
    )

    expect(tags).toContain('content="GBA &amp; Pocket"')
    expect(tags).toContain('content="Dữ liệu trên máy."')
    expect(tags).toContain('content="https://v13tdu0ng.github.io/gocify-apps/gba-pocket/"')
    expect(tags).toContain('content="https://v13tdu0ng.github.io/gocify-apps/og-image.png"')
    expect(tags).toContain('content="1024"')
    expect(tags).toContain('content="576"')
  })
})

describe('previewForOutput', () => {
  test('gives each page its own Vietnamese card', () => {
    expect(previewForOutput('index.html', apps)).toMatchObject({
      title: 'GOCIFY',
      path: '/',
    })
    expect(previewForOutput('gba-pocket/index.html', apps)).toEqual({
      title: 'GBA Pocket',
      description: 'Tóm tắt tiếng Việt.',
      path: '/gba-pocket/',
    })
    expect(previewForOutput('gba-pocket/privacy-policy/index.html', apps)).toEqual({
      title: 'Chính sách quyền riêng tư — GBA Pocket',
      description: 'Chính sách quyền riêng tư của GBA Pocket.',
      path: '/gba-pocket/privacy-policy/',
    })
    expect(previewForOutput('404.html', apps).description).toBe('Không thấy trang này.')
  })

  test('keeps the bundled GBA Pocket summary when the store has no copy', () => {
    expect(previewForOutput('gba-pocket/index.html', []).description).toContain('Android')
  })
})

describe('applySocialPreview', () => {
  test('replaces the title and inserts tags before the head closes', () => {
    const html = applySocialPreview(
      '<html><head><title>GOCIFY</title></head><body></body></html>',
      { title: 'GBA Pocket', description: 'Tóm tắt.', path: '/gba-pocket/' },
      '/gocify-apps',
    )

    expect(html).toContain('<title>GBA Pocket</title>')
    expect(html.indexOf('og:title')).toBeLessThan(html.indexOf('</head>'))
    expect(html).not.toContain('<title>GOCIFY</title>')
  })
})
