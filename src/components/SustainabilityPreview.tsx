import { ArrowRight, Leaf, Sun } from 'lucide-react';
import { Link } from 'react-router-dom';
import FadeInSection from './FadeInSection';

export default function SustainabilityPreview() {
  return (
    <section className="py-20 bg-black">
      <div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
        <div className="grid grid-cols-1 lg:grid-cols-2 gap-12 items-center">
          <FadeInSection threshold={0.2} triggerOnce={false}>
            <div>
              <h2 className="font-heading text-3xl font-bold text-white mb-4 tracking-tight">
                Il nostro impegno per la <span className="text-red-600">sostenibilità</span>
              </h2>
              <p className="font-body text-base text-gray-300 mb-6 leading-relaxed tracking-wide">
                Crediamo fermamente che il futuro delle costruzioni debba essere sostenibile. 
                Per questo adottiamo pratiche e tecnologie che riducono l'impatto ambientale 
                e promuovono l'efficienza energetica in tutti i nostri progetti.
              </p>
              <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mb-6">
                <FadeInSection delay={100} triggerOnce={false}>
                  <div className="bg-[#2c3035] p-6 rounded-lg shadow-md">
                    <Leaf className="w-8 h-8 text-green-500 mb-3" />
                    <h3 className="font-heading text-lg font-semibold text-white mb-2">Materiali eco-sostenibili</h3>
                    <p className="font-body text-sm text-gray-300">Utilizziamo materiali a basso impatto ambientale e provenienti da fonti rinnovabili o riciclate.</p>
                  </div>
                </FadeInSection>
                <FadeInSection delay={200} triggerOnce={false}>
                  <div className="bg-[#2c3035] p-6 rounded-lg shadow-md">
                    <Sun className="w-8 h-8 text-yellow-500 mb-3" />
                    <h3 className="font-heading text-lg font-semibold text-white mb-2">Efficienza energetica</h3>
                    <p className="font-body text-sm text-gray-300">Progettiamo edifici che minimizzano il consumo energetico attraverso isolamento, illuminazione e sistemi HVAC efficienti.</p>
                  </div>
                </FadeInSection>
              </div>
              <FadeInSection delay={300} triggerOnce={false}>
                <Link
                  to="/chi-siamo#sostenibilita"
                  className="font-body inline-flex items-center text-red-600 hover:text-red-700 font-semibold group tracking-wide"
                  onClick={() => window.scrollTo(0, 0)}
                >
                  Scopri di più
                  <ArrowRight className="w-4 h-4 ml-2 group-hover:translate-x-1 transition-transform duration-200" />
                </Link>
              </FadeInSection>
            </div>
          </FadeInSection>
        </div>
      </div>
    </section>
  );
}
