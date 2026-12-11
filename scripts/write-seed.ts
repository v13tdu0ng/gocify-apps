import { readFileSync, writeFileSync } from 'node:fs'
import { ticTacToe } from '../src/lib/tic-tac-toe.ts'

const en = readFileSync('content/gba-pocket-policy.en.md', 'utf8').trim()
const vi = readFileSync('content/gba-pocket-policy.vi.md', 'utf8').trim()
const ticEn = readFileSync('content/tic-tac-toe-policy.en.md', 'utf8').trim()
const ticVi = readFileSync('content/tic-tac-toe-policy.vi.md', 'utf8').trim()

const gba = `insert into public.apps (
  slug,
  name,
  summary_vi,
  summary_en,
  description_vi,
  description_en,
  privacy_policy_vi,
  privacy_policy_en,
  play_store_url,
  policy_updated_on,
  is_published,
  is_home_policy,
  sort_order
) values (
  'gba-pocket',
  'GBA Pocket',
  'Trình chơi game cầm tay trên Android. Dữ liệu game nằm trên máy của bạn.',
  'A handheld-game player for Android. Game files stay on your device.',
  'GBA Pocket để bạn tự thêm file game và chơi trên máy. Thư viện, save và tùy chọn nằm trên thiết bị. App không có tài khoản và không bán dữ liệu cá nhân.',
  'GBA Pocket lets you import your own game files and play them on your device. The library, saves, and settings stay on the device. The app has no account and does not sell personal data.',
  $policy_vi$
${vi}
$policy_vi$,
  $policy_en$
${en}
$policy_en$,
  'https://play.google.com/store/apps/details?id=com.sopa.gbapocket&pcampaignid=web_share',
  '2026-08-11',
  true,
  true,
  0
)
on conflict (slug) do nothing;
`

const tic = `insert into public.apps (
  slug,
  name,
  summary_vi,
  summary_en,
  description_vi,
  description_en,
  privacy_policy_vi,
  privacy_policy_en,
  play_store_url,
  policy_updated_on,
  is_published,
  is_home_policy,
  sort_order
) values (
  '${ticTacToe.slug}',
  '${ticTacToe.name}',
  '${ticTacToe.summaryVi}',
  '${ticTacToe.summaryEn}',
  '${ticTacToe.descriptionVi}',
  '${ticTacToe.descriptionEn}',
  $tic_policy_vi$
${ticVi}
$tic_policy_vi$,
  $tic_policy_en$
${ticEn}
$tic_policy_en$,
  '${ticTacToe.playStoreUrl}',
  '${ticTacToe.policyUpdatedOn}',
  true,
  false,
  1
)
on conflict (slug) do update set
  name = excluded.name,
  summary_vi = excluded.summary_vi,
  summary_en = excluded.summary_en,
  description_vi = excluded.description_vi,
  description_en = excluded.description_en,
  privacy_policy_vi = excluded.privacy_policy_vi,
  privacy_policy_en = excluded.privacy_policy_en,
  play_store_url = excluded.play_store_url,
  policy_updated_on = excluded.policy_updated_on,
  is_published = excluded.is_published;
`

writeFileSync('supabase/seed.sql', `${gba}\n${tic}`)
writeFileSync('supabase/migrations/002_tic_tac_toe.sql', tic)
