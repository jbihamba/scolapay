const chartBars = [
  "h-9",
  "h-14",
  "h-11",
  "h-20",
  "h-16",
  "h-24",
  "h-20",
];

function BrandMark() {
  return <span aria-hidden="true" className="brand-mark" />;
}

export function ProductStory() {
  return (
    <section className="product-story" aria-label="Présentation de ScolaPay">
      <div className="story-content">
        <p className="story-brand">ScolaPay</p>
        <h1>
          Les paiements scolaires,
          <br />
          simplement.
        </h1>
        <p className="story-description">
          Une plateforme sécurisée pour suivre les frais scolaires, encaisser les paiements et piloter votre activité.
        </p>

        <div className="revenue-card" aria-label="Exemple de suivi des encaissements">
          <p className="revenue-label">SUIVI DES ENCAISSEMENTS</p>
          <p className="revenue-value">24 680 000 CDF</p>
          <p className="revenue-caption">Vue de démonstration · données fictives</p>
          <div className="chart-bars" aria-hidden="true">
            {chartBars.map((height, index) => (
              <span key={index} className={`chart-bar ${height}`} />
            ))}
          </div>
        </div>

        <p className="story-footer">Pensé pour les écoles privées de Kinshasa.</p>
        <p className="story-values">SÉCURITÉ&nbsp;&nbsp;·&nbsp;&nbsp;TRANSPARENCE&nbsp;&nbsp;·&nbsp;&nbsp;SIMPLICITÉ</p>
      </div>
    </section>
  );
}

function LoginForm() {
  return (
    <section className="login-stage" aria-label="Connexion à ScolaPay">
      <div className="login-panel">
        <div className="login-heading">
          <div className="login-brand">
            <BrandMark />
            <span>ScolaPay</span>
          </div>
          <h2>Se connecter</h2>
          <p>Accédez à votre espace de gestion des paiements scolaires.</p>
        </div>

        <form className="login-form" action="#" method="post">
          <div className="field-group">
            <label htmlFor="email">Adresse email</label>
            <input id="email" name="email" type="email" autoComplete="email" placeholder="vous@ecole.cd" required />
          </div>

          <div className="field-group">
            <div className="field-label-row">
              <label htmlFor="password">Mot de passe</label>
              <a href="#forgot-password">Mot de passe oublié&nbsp;?</a>
            </div>
            <input id="password" name="password" type="password" autoComplete="current-password" placeholder="••••••••••••" required />
          </div>

          <button type="submit">Se connecter</button>
        </form>

        <p className="login-help">
          Besoin d&apos;accéder à votre compte&nbsp;? <a href="mailto:support@scolapay.cd">Contactez l&apos;administrateur</a>
        </p>
      </div>
    </section>
  );
}

export default function Home() {
  return (
    <main className="auth-layout">
      <ProductStory />
      <LoginForm />
    </main>
  );
}
