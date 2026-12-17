import Image from "next/image";

const chartBars = ["h-9", "h-14", "h-11", "h-20", "h-16", "h-24", "h-20"];

export function ProductStory() {
  return (
    <section
      className="min-w-0 bg-[#19457d] px-14.5 py-13.5 text-white max-[900px]:px-7 max-[900px]:py-9.5 max-[500px]:px-5 max-[500px]:py-7.5"
      aria-label="Présentation de ScolaPay"
    >
      <div className="mx-auto max-w-127.5 max-[900px]:max-w-170">
        <div className="mb-7.5 inline-flex w-55 max-w-full items-center justify-center">
          <Image
            className="block h-auto w-full object-contain"
            src="/assets/scolapay-logo.png"
            alt="ScolaPay"
            width={250}
            height={83}
            priority
          />
        </div>

        <h1 className="m-0 text-[clamp(2.2rem,3.1vw,3.25rem)] font-bold leading-[1.08] tracking-[-0.04em] text-white">
          Les paiements scolaires,
          <br />
          simplement.
        </h1>
        <p className="my-6.5 text-base leading-[1.45] text-[#c8d8ee] max-[500px]:text-sm">
          Une plateforme sécurisée pour suivre les frais scolaires, encaisser les paiements et piloter votre activité.
        </p>

        <div className="card max-w-97.5 rounded-[14px] bg-[#22578f] p-5.5 max-[900px]:max-w-none">
          <p className="m-0 text-[10px] font-bold tracking-[0.02em] text-[#bed3ec]">SUIVI DES ENCAISSEMENTS</p>
          <p className="my-2.75 text-[30px] font-medium tracking-[0.01em] text-white max-[500px]:text-[26px]">24 680 000 CDF</p>
          <p className="mb-2.5 mt-0 text-[11px] text-[#b9d0e9]">Vue de démonstration · données fictives</p>
          <div className="flex h-25 items-end gap-2" aria-hidden="true">
            {chartBars.map((height, index) => (
              <span key={`${height}-${index}`} className={`block h-auto w-9 rounded-[4px_4px_3px_3px] bg-[#78afea] ${height} max-[500px]:w-[calc((100%-48px)/7)]`} />
            ))}
          </div>
        </div>

        <p className="my-7 text-sm text-[#c8d8ee]">Pensé pour les écoles privées de Kinshasa.</p>
        <p className="m-0 text-[10px] font-bold tracking-[0.02em] text-[#b7cde7]">SÉCURITÉ&nbsp;&nbsp;·&nbsp;&nbsp;TRANSPARENCE&nbsp;&nbsp;·&nbsp;&nbsp;SIMPLICITÉ</p>
      </div>
    </section>
  );
}

function LoginForm() {
  return (
    <section
      className="flex min-w-0 items-center justify-center bg-[#f4f7fb] p-20 max-[900px]:p-9 max-[500px]:p-3"
      aria-label="Connexion à ScolaPay"
    >
      <div className="min-h-129.5 w-full max-w-210 bg-white p-10 max-[900px]:min-h-0 max-[900px]:p-8 max-[500px]:px-5 max-[500px]:py-7">
        <div className="max-w-125">
          <h2 className="m-0 text-[clamp(2rem,3vw,2.8rem)] font-bold leading-[1.1] tracking-[-0.04em] text-[#192f53]">Se connecter</h2>
          <p className="mb-5 mt-3.75 text-sm text-[#657795]">Accédez à votre espace de gestion des paiements scolaires.</p>
        </div>

        <form className="max-w-125" action="#" method="post">
          <div className="form-control mt-4.25">
            <label className="label p-0 pb-1.75" htmlFor="email">
              <span className="label-text text-xs font-bold text-[#192f53]">Adresse email</span>
            </label>
            <input className="input input-bordered h-11.5 w-full rounded-[9px] border-[#cbd5e1] bg-transparent px-3.75 text-sm focus:border-[#19457d]" id="email" name="email" type="email" autoComplete="email" placeholder="vous@ecole.cd" required />
          </div>

          <div className="form-control mt-4.25">
            <div className="flex items-start justify-between gap-4 pb-1.75 max-[500px]:flex-col max-[500px]:gap-0">
              <label className="label p-0" htmlFor="password">
                <span className="label-text text-xs font-bold text-[#192f53]">Mot de passe</span>
              </label>
              <a className="text-xs text-[#2862e6] no-underline hover:underline" href="#forgot-password">Mot de passe oublié&nbsp;?</a>
            </div>
            <input className="input input-bordered h-11.5 w-full rounded-[9px] border-[#cbd5e1] bg-transparent px-3.75 text-sm focus:border-[#19457d]" id="password" name="password" type="password" autoComplete="current-password" placeholder="••••••••••••" required />
          </div>

          <button className="btn mt-6.25 h-11.5 min-h-0 w-full rounded-[9px] border-[#19457d] bg-[#19457d] text-[13px] text-white hover:border-[#143762] hover:bg-[#143762]" type="submit">Se connecter</button>
        </form>

        <p className="mt-4.75 max-w-125 text-xs text-[#657795]">
          Besoin d&apos;accéder à votre compte? <a className="text-[#2862e6] no-underline hover:underline" href="mailto:support@scolapay.cd">Contactez l&apos;administrateur</a>
        </p>
      </div>
    </section>
  );
}

export default function Home() {
  return <main className="grid min-h-svh grid-cols-[minmax(0,42%)_minmax(0,1fr)] overflow-x-hidden max-[900px]:block"><ProductStory /><LoginForm /></main>;
}
