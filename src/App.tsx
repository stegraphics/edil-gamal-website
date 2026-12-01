import { useEffect, useRef } from 'react';
import { BrowserRouter as Router, Routes, Route, Navigate, useLocation } from 'react-router-dom';
import Home from './pages/Home';
import AboutUs from './pages/AboutUs';
import Contacts from './pages/Contacts';
import Insights from './pages/Insights';
import Projects from './pages/Projects';
import ScrollToHashElement from './components/ScrollToHashElement';

function MetaPixelPageView() {
  const location = useLocation();
  const prevPath = useRef(location.pathname);

  useEffect(() => {
    if (prevPath.current !== location.pathname) {
      prevPath.current = location.pathname;
      window.fbq?.('track', 'PageView');
    }
  }, [location.pathname]);

  return null;
}

function App() {
  return (
    <Router>
      <ScrollToHashElement />
      <MetaPixelPageView />
      <div className="app-container">
        <Routes>
          <Route path="/" element={<Home />} />
          <Route path="/chi-siamo" element={<AboutUs />} />
          <Route path="/progetti" element={<Projects />} />
          <Route path="/contatti" element={<Contacts />} />
          <Route path="/approfondimenti" element={<Insights />} />
          <Route path="*" element={<Navigate to="/" replace />} />
        </Routes>
      </div>
    </Router>
  );
}

export default App;