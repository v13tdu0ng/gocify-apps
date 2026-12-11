import en from '../../content/gba-pocket-policy.en.md?raw'
import vi from '../../content/gba-pocket-policy.vi.md?raw'
import ticTacToeEn from '../../content/tic-tac-toe-policy.en.md?raw'
import ticTacToeVi from '../../content/tic-tac-toe-policy.vi.md?raw'
import icon from '../assets/gba-pocket.png'
import ticTacToeIcon from '../assets/tic-tac-toe.png'
import type { StoreApp } from './apps'
import { ticTacToe } from './tic-tac-toe'

export const gbaPocketPlayUrl =
  'https://play.google.com/store/apps/details?id=com.sopa.gbapocket&pcampaignid=web_share'

// Apps whose detail page shows the big "Download on Google Play" button.
export const playStoreUrls: Record<string, string> = {
  'gba-pocket': gbaPocketPlayUrl,
  [ticTacToe.slug]: ticTacToe.playStoreUrl,
}

export function bundledApps(): StoreApp[] {
  return [
    {
      slug: 'gba-pocket',
      name: 'GBA Pocket',
      summaryVi: 'Trình chơi game cầm tay trên Android. Dữ liệu game nằm trên máy của bạn.',
      summaryEn: 'A handheld-game player for Android. Game files stay on your device.',
      descriptionVi:
        'GBA Pocket để bạn tự thêm file game và chơi trên máy. Thư viện, save và tùy chọn nằm trên thiết bị. App không có tài khoản và không bán dữ liệu cá nhân.',
      descriptionEn:
        'GBA Pocket lets you import your own game files and play them on your device. The library, saves, and settings stay on the device. The app has no account and does not sell personal data.',
      privacyVi: vi,
      privacyEn: en,
      playStoreUrl: gbaPocketPlayUrl,
      iconUrl: icon,
      apkUrl: null,
      apkVersion: null,
      policyUpdatedOn: '2026-08-11',
      screenshots: [],
      isHomePolicy: true,
    },
    {
      slug: ticTacToe.slug,
      name: ticTacToe.name,
      summaryVi: ticTacToe.summaryVi,
      summaryEn: ticTacToe.summaryEn,
      descriptionVi: ticTacToe.descriptionVi,
      descriptionEn: ticTacToe.descriptionEn,
      privacyVi: ticTacToeVi,
      privacyEn: ticTacToeEn,
      playStoreUrl: ticTacToe.playStoreUrl,
      iconUrl: ticTacToeIcon,
      apkUrl: null,
      apkVersion: null,
      policyUpdatedOn: ticTacToe.policyUpdatedOn,
      screenshots: [],
      isHomePolicy: false,
    },
  ]
}

export function mergeStoreApps(remote: StoreApp[]): StoreApp[] {
  const bundled = bundledApps()
  const bySlug = new Map(bundled.map((app) => [app.slug, app]))
  const seen = new Set(remote.map((app) => app.slug))
  const withIcons = remote.map((app) => {
    const local = bySlug.get(app.slug)
    if (!local || app.iconUrl) return app
    return { ...app, iconUrl: local.iconUrl }
  })
  return [...withIcons, ...bundled.filter((app) => !seen.has(app.slug))]
}
