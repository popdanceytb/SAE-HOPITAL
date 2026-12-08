import React, { useState } from 'react';
//import './LoginPage.css'; // Optionnel, ou tu peux mettre les styles dans App.css

const LoginPage = ({ onLoginSuccess }) => {
  const [email, setEmail] = useState('');
  const [password, setPassword] = useState('');
  const [error, setError] = useState('');
  const [isLoading, setIsLoading] = useState(false);

  // Comptes fictifs pour tester le frontend sans attendre le backend
  const MOCK_USERS = [
    { email: 'admin@hopital.fr', password: 'admin', role: 'ADMIN', name: 'Administrateur' },
    { email: 'planif@hopital.fr', password: 'planif', role: 'PLANIFICATEUR', name: 'Dr. Martin' },
    { email: 'lecture@hopital.fr', password: 'lecture', role: 'LECTEUR', name: 'Secrétariat' }
  ];

  const handleSubmit = (e) => {
    e.preventDefault();
    setError('');
    setIsLoading(true);

    // Simulation d'un appel API (à remplacer plus tard par un fetch/axios vers ton backend)
    setTimeout(() => {
      const userFound = MOCK_USERS.find(
        (u) => u.email === email && u.password === password
      );

      if (userFound) {
        // Sauvegarde des infos utilisateur (sans le mot de passe)
        const sessionData = {
          email: userFound.email,
          role: userFound.role,
          name: userFound.name,
          token: 'fake-jwt-token-for-prototype'
        };
        localStorage.setItem('user_session', JSON.stringify(sessionData));
        
        if (onLoginSuccess) {
          onLoginSuccess(sessionData);
        }
      } else {
        setError('Identifiant ou mot de passe incorrect.');
      }
      setIsLoading(false);
    }, 400);
  };

  // Fonction pratique pour remplir automatiquement les champs en phase de dev
  const fillDemoAccount = (demoEmail, demoPass) => {
    setEmail(demoEmail);
    setPassword(demoPass);
    setError('');
  };

  return (
    <div className="login-container">
      <div className="login-card">
        <div className="login-header">
          <h2>Planification Parcours de Soins</h2>
          <p>Connectez-vous pour accéder à l'espace de gestion</p>
        </div>

        {error && <div className="login-error">{error}</div>}

        <form onSubmit={handleSubmit} className="login-form">
          <div className="form-group">
            <label htmlFor="email">Adresse e-mail</label>
            <input
              id="email"
              type="email"
              placeholder="ex: planif@hopital.fr"
              value={email}
              onChange={(e) => setEmail(e.target.value)}
              required
            />
          </div>

          <div className="form-group">
            <label htmlFor="password">Mot de passe</label>
            <input
              id="password"
              type="password"
              placeholder="••••••••"
              value={password}
              onChange={(e) => setPassword(e.target.value)}
              required
            />
          </div>

          <button type="submit" className="login-btn" disabled={isLoading}>
            {isLoading ? 'Connexion en cours...' : 'Se connecter'}
          </button>
        </form>

        {/* Encart d'aide pour tes tests et la soutenance */}
        <div className="demo-accounts">
          <p className="demo-title">Accès rapide (Prototype) :</p>
          <div className="demo-buttons">
            <button type="button" onClick={() => fillDemoAccount('admin@hopital.fr', 'admin')}>
              Admin
            </button>
            <button type="button" onClick={() => fillDemoAccount('planif@hopital.fr', 'planif')}>
              Planificateur
            </button>
            <button type="button" onClick={() => fillDemoAccount('lecture@hopital.fr', 'lecture')}>
              Lecteur
            </button>
          </div>
        </div>
      </div>
    </div>
  );
};

export default LoginPage;