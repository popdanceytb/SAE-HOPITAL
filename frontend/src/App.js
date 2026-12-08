import React, { useState, useEffect } from 'react';
import './App.css';
import LoginPage from './pages/LoginPage';
import PlanningPage from './pages/PlanningPage';
import DataPage from './pages/DataPage';

function App() {
  const [user, setUser] = useState(null);
  const [activeTab, setActiveTab] = useState('planning'); // 'planning' ou 'data'

  // Vérifier si l'utilisateur est déjà connecté au rechargement de la page
  useEffect(() => {
    const savedSession = localStorage.getItem('user_session');
    if (savedSession) {
      setUser(JSON.parse(savedSession));
    }
  }, []);

  const handleLogout = () => {
    localStorage.removeItem('user_session');
    setUser(null);
  };

  // Si non connecté, on affiche uniquement la page de Login
  if (!user) {
    return <LoginPage onLoginSuccess={(userData) => setUser(userData)} />;
  }

  return (
    <div className="App">
      {/* Barre de navigation globale */}
      <header className="app-navbar">
        <div className="nav-brand">
          <strong>Parcours Soins</strong>
        </div>

        <nav className="nav-links">
          <button
            className={activeTab === 'planning' ? 'active' : ''}
            onClick={() => setActiveTab('planning')}
          >
            Planning
          </button>
          
          {/* Exemple de contrôle d'accès : un simple lecteur ne modifie pas les données */}
          {user.role !== 'LECTEUR' && (
            <button
              className={activeTab === 'data' ? 'active' : ''}
              onClick={() => setActiveTab('data')}
            >
              Données & Ressources
            </button>
          )}
        </nav>

        <div className="nav-user">
          <span>{user.name} ({user.role})</span>
          <button onClick={handleLogout} className="logout-btn">
            Déconnexion
          </button>
        </div>
      </header>

      {/* Affichage de la page active */}
      <main className="app-content">
        {activeTab === 'planning' ? (
          <PlanningPage user={user} />
        ) : (
          <DataPage user={user} />
        )}
      </main>
    </div>
  );
}

export default App;