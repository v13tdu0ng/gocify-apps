import { copy, type Lang } from '../lib/i18n'

export const CONTACT_EMAIL = 'code.with.dobby@gmail.com'
export const contactHref = `mailto:${CONTACT_EMAIL}?subject=${encodeURIComponent('GOCIFY')}`

export function ContactFab({ lang }: { lang: Lang }) {
  return (
    <a className="contact-fab" href={contactHref} title={CONTACT_EMAIL}>
      <svg
        className="contact-fab-icon"
        viewBox="0 0 24 24"
        width="26"
        height="26"
        fill="none"
        stroke="currentColor"
        strokeWidth="2.4"
        strokeLinecap="round"
        strokeLinejoin="round"
        aria-hidden="true"
        focusable="false"
      >
        <rect x="3" y="5" width="18" height="14" rx="3" />
        <path d="M4 7l8 6 8-6" />
      </svg>
      <span className="contact-fab-label">{copy[lang].contact}</span>
    </a>
  )
}
