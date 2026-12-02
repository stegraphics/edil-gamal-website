export default function MobileQuoteButton() {
  return (
    <div className="fixed inset-x-0 bottom-5 z-50 flex justify-center px-4 md:hidden pointer-events-none">
      <a
        href="https://wa.me/393406038768?text=Buongiorno%2C%20vorrei%20richiedere%20un%20preventivo."
        target="_blank"
        rel="noopener noreferrer"
        aria-label="Richiedi Preventivo su WhatsApp"
        onClick={() => window.fbq?.('track', 'Contact')}
        className="liquid-glass-3d pointer-events-auto flex items-center justify-center rounded-full max-w-full whitespace-nowrap px-8 sm:px-12 py-5 sm:py-6 text-white font-body font-bold tracking-wide text-xl sm:text-2xl active:scale-95 transition-transform duration-200"
      >
        Richiedi Preventivo
      </a>
    </div>
  );
}
