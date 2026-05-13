#!/bin/bash

set -e

echo "🧢 Criando projeto MatchPoint Tennis News..."

PROJECT_DIR="matchpoint-tennis-news"
mkdir -p "$PROJECT_DIR"
cd "$PROJECT_DIR"

# Criar diretórios necessários
mkdir -p src/app/api/{noticias,jogadores,torneios,produtos,rankings}
mkdir -p src/app/{jogadores,torneios,produtos,rankings,noticia/[slug]}
mkdir -p src/components

# package.json
cat << 'EOF' > package.json
{
  "name": "matchpoint-tennis-news",
  "version": "0.1.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "lint": "next lint"
  },
  "dependencies": {
    "next": "14.2.3",
    "react": "^18",
    "react-dom": "^18"
  }
}
EOF

# next.config.js
cat << 'EOF' > next.config.js
/** @type {import('next').NextConfig} */
const nextConfig = {};

module.exports = nextConfig;
EOF

# jsconfig.json
cat << 'EOF' > jsconfig.json
{
  "compilerOptions": {
    "baseUrl": ".",
    "paths": {
      "@/*": ["./src/*"]
    }
  }
}
EOF

# src/app/globals.css
cat << 'EOF' > src/app/globals.css
@import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

:root {
  --primary: #2e7d32;
  --primary-dark: #1b5e20;
  --primary-light: #4caf50;
  --bg-primary: #0a0a0a;
  --bg-secondary: #121212;
  --bg-tertiary: #1a1a1a;
  --text-primary: #f5f5f5;
  --text-secondary: #b0b0b0;
  --border: #333;
  --shadow: 0 8px 32px rgba(0,0,0,0.3);
  --shadow-hover: 0 16px 48px rgba(0,0,0,0.4);
}

* {
  box-sizing: border-box;
}

body {
  font-family: 'Inter', sans-serif;
  background: var(--bg-primary);
  color: var(--text-primary);
  margin: 0;
  line-height: 1.6;
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 1rem;
}

.header {
  position: sticky;
  top: 0;
  backdrop-filter: blur(20px);
  background: rgba(10,10,10,0.95);
  border-bottom: 1px solid var(--border);
  z-index: 100;
}

.header .container {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding: 1rem 0;
}

.logo {
  font-size: 1.8rem;
  font-weight: 700;
  background: linear-gradient(135deg, var(--primary), var(--primary-light));
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  text-decoration: none;
}

.nav {
  display: flex;
  gap: 2rem;
}

.nav a {
  color: var(--text-primary);
  text-decoration: none;
  font-weight: 500;
  transition: color 0.3s;
}

.nav a:hover {
  color: var(--primary);
}

.search-bar {
  background: var(--bg-secondary);
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 0.5rem 1rem;
  color: var(--text-primary);
  width: 250px;
}

.hamburger {
  display: none;
  flex-direction: column;
  gap: 4px;
  cursor: pointer;
}

.hamburger span {
  width: 25px;
  height: 3px;
  background: var(--text-primary);
  transition: 0.3s;
}

.hero {
  background: linear-gradient(135deg, var(--primary), var(--primary-light));
  padding: 6rem 0;
  text-align: center;
}

.hero h1 {
  font-size: 3.5rem;
  margin: 0 0 1rem;
  font-weight: 700;
}

.hero p {
  font-size: 1.3rem;
  margin: 0;
  opacity: 0.95;
}

section {
  padding: 4rem 0;
}

h1, h2, h3 {
  text-align: center;
  margin-bottom: 3rem;
}

h1 { font-size: 2.8rem; }

h2 { font-size: 2.3rem; }

.grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
  gap: 2rem;
}

.grid-4 {
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
}

.card {
  background: var(--bg-secondary);
  border-radius: 12px;
  overflow: hidden;
  box-shadow: var(--shadow);
  transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
  text-decoration: none;
  color: inherit;
  opacity: 0;
  transform: translateY(30px);
  animation: fadeInUp 0.6s ease forwards;
}

.card:hover {
  transform: translateY(-8px);
  box-shadow: var(--shadow-hover);
}

.card-image,
.player-image,
.tournament-header,
.product-image,
.noticia-image {
  height: 200px;
  background-size: cover;
  background-position: center;
}

.card-content {
  padding: 1.5rem;
}

.tag {
  display: inline-block;
  padding: 0.3rem 0.8rem;
  border-radius: 20px;
  font-size: 0.75rem;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.tag-jogadores { background: #4caf50; color: white; }
.tag-torneios { background: #2196f3; color: white; }
.tag-produtos { background: #ff9800; color: white; }
.tag-rankings { background: #9c27b0; color: white; }
.tag-mercado { background: #f44336; color: white; }

.status-proximo { background: #ff9800; color: white; }
.status-em-andamento { background: #4caf50; color: white; }
.status-encerrado { background: #757575; color: white; }

.preco {
  font-size: 1.5rem;
  font-weight: 700;
  color: var(--primary);
  margin: 0.5rem 0;
}

.marca {
  color: var(--primary);
  font-weight: 600;
}

.cat-card {
  display: flex;
  align-items: center;
  justify-content: center;
  height: 150px;
  background: var(--bg-tertiary);
  border-radius: 12px;
  text-decoration: none;
  color: inherit;
  transition: all 0.3s;
  border: 2px solid transparent;
  text-align: center;
}

.cat-card:hover {
  transform: scale(1.05);
  border-color: var(--primary);
  background: var(--bg-secondary);
}

.noticia-container {
  display: grid;
  grid-template-columns: 2fr 1fr;
  gap: 3rem;
  padding: 2rem 0;
}

.noticia-main {
  background: var(--bg-secondary);
  border-radius: 12px;
  overflow: hidden;
}

.noticia-image {
  height: 400px;
}

.noticia-meta {
  padding: 1.5rem;
  display: flex;
  gap: 1rem;
  flex-wrap: wrap;
  align-items: center;
  border-bottom: 1px solid var(--border);
}

.noticia-conteudo {
  padding: 2.5rem;
}

.noticia-conteudo p {
  margin-bottom: 1rem;
}

.sidebar {
  background: var(--bg-secondary);
  border-radius: 12px;
  padding: 1.5rem;
}

.sidebar h3 {
  margin: 0 0 1.5rem;
  text-align: left;
}

.footer {
  background: var(--bg-primary);
  border-top: 1px solid var(--border);
  padding: 4rem 0 2rem;
  margin-top: 4rem;
}

.footer .container {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 2rem;
  text-align: center;
}

.newsletter {
  display: flex;
  flex-direction: column;
  gap: 1rem;
}

.newsletter input {
  background: var(--bg-secondary);
  border: 1px solid var(--border);
  border-radius: 8px;
  padding: 0.75rem 1rem;
  color: var(--text-primary);
}

.newsletter button {
  background: var(--primary);
  color: white;
  border: none;
  padding: 0.75rem 1.5rem;
  border-radius: 8px;
  cursor: pointer;
  font-weight: 600;
  transition: background 0.3s;
}

.newsletter button:hover {
  background: var(--primary-dark);
}

@keyframes fadeInUp {
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.card:nth-child(1) { animation-delay: 0.1s; }
.card:nth-child(2) { animation-delay: 0.2s; }
.card:nth-child(3) { animation-delay: 0.3s; }
.card:nth-child(4) { animation-delay: 0.4s; }
.card:nth-child(5) { animation-delay: 0.5s; }
.card:nth-child(6) { animation-delay: 0.6s; }
.card:nth-child(7) { animation-delay: 0.7s; }
.card:nth-child(8) { animation-delay: 0.8s; }

/* Scrollbar */
::-webkit-scrollbar {
  width: 8px;
}

::-webkit-scrollbar-track {
  background: var(--bg-secondary);
}

::-webkit-scrollbar-thumb {
  background: var(--primary);
  border-radius: 4px;
}

::-webkit-scrollbar-thumb:hover {
  background: var(--primary-light);
}

/* Responsivo */
@media (max-width: 768px) {
  .hamburger {
    display: flex;
  }

  .nav {
    position: fixed;
    top: 100%;
    left: 0;
    right: 0;
    background: rgba(10,10,10,0.98);
    flex-direction: column;
    padding: 2rem;
    gap: 1.5rem;
    transform: translateY(-100%);
    opacity: 0;
    transition: all 0.3s;
  }

  .nav.open {
    transform: translateY(0);
    opacity: 1;
  }

  .search-bar {
    width: 200px;
    order: 3;
  }

  .hero h1 {
    font-size: 2.5rem;
  }

  .hero p {
    font-size: 1.1rem;
  }

  .grid {
    grid-template-columns: 1fr;
  }

  .grid-4 {
    grid-template-columns: repeat(2, 1fr);
  }

  .noticia-container {
    grid-template-columns: 1fr;
    gap: 2rem;
  }

  .noticia-image {
    height: 250px;
  }

  section {
    padding: 2rem 0;
  }

  h1 { font-size: 2.2rem; }
  h2 { font-size: 1.8rem; }
}

@media (max-width: 480px) {
  .container {
    padding: 0 0.5rem;
  }

  .grid-4 {
    grid-template-columns: 1fr;
  }
}
EOF

# src/app/layout.js (corrigido sintaxe)
cat << 'EOF' > src/app/layout.js
import './globals.css'
import Header from '@/components/Header'
import Footer from '@/components/Footer'

export const metadata = {
  title: 'MatchPoint Tennis News',
  description: 'Sua fonte definitiva de notícias do mundo do tênis'
}

export default function RootLayout({ children }) {
  return (
    <html lang="pt-BR">
      <body>
        <Header />
        {children}
        <Footer />
      </body>
    </html>
  )
}
EOF

# src/app/page.js (URL relativa)
cat << 'EOF' > src/app/page.js
import NewsCard from '@/components/NewsCard'

async function HomePage() {
  const res = await fetch('/api/noticias', { next: { revalidate: 3600 } })
  const noticias = await res.json()
  const destaques = noticias.slice(0, 3)
  const ultimas = noticias.slice(3, 9)

  return (
    <main>
      <section className="hero">
        <div className="hero-content container">
          <h1>MatchPoint Tennis News</h1>
          <p>Sua fonte definitiva de notícias do mundo do tênis</p>
        </div>
      </section>
      <section className="destaques container">
        <h2>Destaques</h2>
        <div className="grid">
          {destaques.map((noticia, index) => (
            <NewsCard key={noticia.id} noticia={noticia} index={index} />
          ))}
        </div>
      </section>
      <section className="ultimas container">
        <h2>Últimas Notícias</h2>
        <div className="grid">
          {ultimas.map((noticia, index) => (
            <NewsCard key={noticia.id} noticia={noticia} index={3 + index} />
          ))}
        </div>
      </section>
      <section className="categorias container">
        <h2>Categorias Rápidas</h2>
        <div className="grid-4">
          <a href="/jogadores" className="cat-card"><h3>Jogadores</h3></a>
          <a href="/torneios" className="cat-card"><h3>Torneios</h3></a>
          <a href="/produtos" className="cat-card"><h3>Produtos</h3></a>
          <a href="/rankings" className="cat-card"><h3>Rankings</h3></a>
        </div>
      </section>
    </main>
  )
}

export default HomePage
EOF

# src/app/jogadores/page.js (URL relativa)
cat << 'EOF' > src/app/jogadores/page.js
import PlayerCard from '@/components/PlayerCard'
import NewsCard from '@/components/NewsCard'

async function JogadoresPage() {
  const resJ = await fetch('/api/jogadores', { next: { revalidate: 3600 } })
  const jogadores = await resJ.json()
  const resN = await fetch('/api/noticias', { next: { revalidate: 3600 } })
  const noticias = await resN.json()
  const noticiasJog = noticias.filter(n => n.categoria === 'Jogadores').slice(0, 6)

  return (
    <main className="container">
      <h1>Jogadores em Destaque</h1>
      <div className="grid">
        {jogadores.map((jogador, index) => (
          <PlayerCard key={jogador.id} jogador={jogador} index={index} />
        ))}
      </div>
      <section>
        <h2>Últimas Notícias dos Jogadores</h2>
        <div className="grid">
          {noticiasJog.map((noticia, index) => (
            <NewsCard key={noticia.id} noticia={noticia} index={index} />
          ))}
        </div>
      </section>
    </main>
  )
}

export default JogadoresPage
EOF

# src/app/torneios/page.js
cat << 'EOF' > src/app/torneios/page.js
import TournamentCard from '@/components/TournamentCard'
import NewsCard from '@/components/NewsCard'

async function TorneiosPage() {
  const resT = await fetch('/api/torneios', { next: { revalidate: 3600 } })
  const torneios = await resT.json()
  const resN = await fetch('/api/noticias', { next: { revalidate: 3600 } })
  const noticias = await resN.json()
  const noticiasT = noticias.filter(n => n.categoria === 'Torneios').slice(0, 6)

  return (
    <main className="container">
      <h1>Principais Torneios</h1>
      <div className="grid">
        {torneios.map((torneio, index) => (
          <TournamentCard key={torneio.id} torneio={torneio} index={index} />
        ))}
      </div>
      <section>
        <h2>Notícias sobre Torneios</h2>
        <div className="grid">
          {noticiasT.map((noticia, index) => (
            <NewsCard key={noticia.id} noticia={noticia} index={index} />
          ))}
        </div>
      </section>
    </main>
  )
}

export default TorneiosPage
EOF

# src/app/produtos/page.js
cat << 'EOF' > src/app/produtos/page.js
import ProductCard from '@/components/ProductCard'
import NewsCard from '@/components/NewsCard'

async function ProdutosPage() {
  const resP = await fetch('/api/produtos', { next: { revalidate: 3600 } })
  const produtos = await resP.json()
  const resN = await fetch('/api/noticias', { next: { revalidate: 3600 } })
  const noticias = await resN.json()
  const noticiasP = noticias.filter(n => n.categoria === 'Produtos').slice(0, 6)

  return (
    <main className="container">
      <h1>Produtos e Acessórios</h1>
      <div className="grid">
        {produtos.map((produto, index) => (
          <ProductCard key={produto.id} produto={produto} index={index} />
        ))}
      </div>
      <section>
        <h2>Novidades e Reviews</h2>
        <div className="grid">
          {noticiasP.map((noticia, index) => (
            <NewsCard key={noticia.id} noticia={noticia} index={index} />
          ))}
        </div>
      </section>
    </main>
  )
}

export default ProdutosPage
EOF

# src/app/rankings/page.js
cat << 'EOF' > src/app/rankings/page.js
'use client'
import { useState, useEffect } from 'react'

export default function RankingsPage() {
  const [data, setData] = useState({ rankingATP: [], rankingWTA: [] })
  const [activeTab, setActiveTab] = useState('ATP')

  useEffect(() => {
    fetch('/api/rankings').then(r => r.json()).then(setData).catch(console.error)
  }, [])

  const rankings = activeTab === 'ATP' ? data.rankingATP : data.rankingWTA

  const getVarIcon = (v) => v === 'subiu' ? '📈' : v === 'desceu' ? '📉' : '➡️'
  const getVarColor = (v) => v === 'subiu' ? '#4caf50' : v === 'desceu' ? '#f44336' : '#ffeb3b'

  return (
    <main className="container">
      <h1>🏆 Ranking Mundial de Tênis</h1>
      <div style={{ display: 'flex', justifyContent: 'center', gap: '1rem', marginBottom: '2rem' }}>
        <button onClick={() => setActiveTab('ATP')} style={{
          padding: '0.75rem 2rem',
          borderRadius: '12px',
          border: 'none',
          fontWeight: 'bold',
          fontSize: '1.1rem',
          background: activeTab === 'ATP' ? 'linear-gradient(135deg, #2e7d32, #4caf50)' : '#333',
          color: 'white',
          cursor: 'pointer',
          transition: 'all 0.3s'
        }}>ATP (Masculino)</button>
        <button onClick={() => setActiveTab('WTA')} style={{
          padding: '0.75rem 2rem',
          borderRadius: '12px',
          border: 'none',
          fontWeight: 'bold',
          fontSize: '1.1rem',
          background: activeTab === 'WTA' ? 'linear-gradient(135deg, #e91e63, #9c27b0)' : '#333',
          color: 'white',
          cursor: 'pointer',
          transition: 'all 0.3s'
        }}>WTA (Feminino)</button>
      </div>
      <div style={{ overflowX: 'auto' }}>
        <table style={{ width: '100%', borderCollapse: 'collapse', background: '#1a1a1a', borderRadius: '12px', overflow: 'hidden' }}>
          <thead>
            <tr style={{ background: 'linear-gradient(135deg, #2e7d32, #1b5e20)' }}>
              <th style={{ padding: '1rem', textAlign: 'left', fontSize: '1.1rem', color: 'white' }}>#</th>
              <th style={{ padding: '1rem', textAlign: 'left', fontSize: '1.1rem', color: 'white' }}>Jogador</th>
              <th style={{ padding: '1rem', textAlign: 'left', fontSize: '1.1rem', color: 'white' }}>Pontos</th>
              <th style={{ padding: '1rem', textAlign: 'left', fontSize: '1.1rem', color: 'white' }}>Variação</th>
            </tr>
          </thead>
          <tbody>
            {rankings.map((item) => {
              const top3 = item.posicao <= 3
              const bgTop = item.posicao === 1 ? '#ffd70033' : item.posicao === 2 ? '#c0c0c033' : item.posicao === 3 ? '#cd7f3233' : 'transparent'
              return (
                <tr key={item.posicao} style={{ borderTop: '1px solid #333', background: bgTop }}>
                  <td style={{ padding: '1rem', fontWeight: 'bold', fontSize: '1.5rem' }}>{item.posicao}º</td>
                  <td style={{ padding: '1rem', fontWeight: '600', fontSize: '1.1rem' }}>{item.pais} {item.nome}</td>
                  <td style={{ padding: '1rem', fontFamily: 'monospace', fontSize: '1.1rem' }}>{item.pontos.toLocaleString('pt-BR')}</td>
                  <td style={{ padding: '1rem', fontSize: '1.3rem', color: getVarColor(item.variacao) }}>
                    {getVarIcon(item.variacao)} {item.variacao}
                  </td>
                </tr>
              )
            })}
          </tbody>
        </table>
      </div>
    </main>
  )
}
EOF

# src/app/noticia/[slug]/page.js (URL relativa)
cat << 'EOF' > src/app/noticia/[slug]/page.js
import NewsCard from '@/components/NewsCard'
import { notFound } from 'next/navigation'

async function NoticiaPage({ params }) {
  const { slug } = params
  const res = await fetch('/api/noticias', { next: { revalidate: 3600 } })
  const noticias = await res.json()
  const noticia = noticias.find(n => n.slug === slug)
  if (!noticia) notFound()
  const relacionadas = noticias.filter(n => n.categoria === noticia.categoria && n.id !== noticia.id).slice(0, 3)

  return (
    <div className="noticia-container container">
      <article className="noticia-main">
        <div className="noticia-image" style={{ backgroundImage: noticia.imageGradient }} />
        <div className="noticia-meta">
          <span className={`tag tag-${noticia.categoria.toLowerCase()}`}>{noticia.categoria}</span>
          <time>{new Date(noticia.data).toLocaleDateString('pt-BR')}</time>
          <span>Por {noticia.autor}</span>
        </div>
        <h1>{noticia.titulo}</h1>
        <div className="noticia-conteudo" dangerouslySetInnerHTML={{ __html: noticia.conteudo }} />
      </article>
      <aside className="sidebar">
        <h3>Notícias Relacionadas</h3>
        <div className="grid">
          {relacionadas.map(n => <NewsCard key={n.id} noticia={n} />)}
        </div>
      </aside>
    </div>
  )
}

export default NoticiaPage
EOF

# src/app/api/noticias/route.js
cat << 'EOF' > src/app/api/noticias/route.js
export async function GET() {
  const noticias = [
    {
      id: 1,
      slug: 'sinner-vence-australian-open-2024',
      titulo: 'Jannik Sinner Conquista Australian Open 2024 em Final Épica!',
      resumo: 'Italiano de 22 anos derrota Medvedev e leva primeiro Grand Slam da carreira.',
      categoria: 'Torneios',
      data: '2024-01-28T00:00:00Z',
      autor: 'Maria Santos',
      conteudo: '<p>Na final mais emocionante do <strong>Australian Open 2024</strong>, <strong>Jannik Sinner</strong> superou <strong>Daniil Medvedev</strong> por 3 sets a 1, com parciais de 6-3, 6-4, 4-6 e 6-3. O jovem italiano, de apenas 22 anos, se tornou o primeiro de seu país a vencer o torneio.</p><p>Sinner mostrou um jogo sólido do fundo de quadra e um serviço impecável, quebrando o russo nos momentos decisivos. Esta vitória marca o início de uma nova era no tênis masculino.</p>',
      imageGradient: 'linear-gradient(135deg, #ff6b35, #f7931e)'
    },
    {
      id: 2,
      slug: 'alcaraz-bicampeao-roland-garros',
      titulo: 'Carlos Alcaraz Bicampeão em Roland Garros!',
      resumo: 'Espanhol derrota Zverev na final e confirma domínio no saibro.',
      categoria: 'Torneios',
      data: '2024-06-09T00:00:00Z',
      autor: 'Pedro Oliveira',
      conteudo: '<p><strong>Carlos Alcaraz</strong> levantou o troféu de <strong>Roland Garros</strong> pela segunda vez consecutiva, vencendo <strong>Alexander Zverev</strong> por 3-2 em uma batalha de cinco sets épica.</p><p>O espanhol demonstrou resiliência incrível, salvando match points e dominando com seu forehand devastador. Aos 21 anos, Alcaraz já tem dois RG na coleção.</p>',
      imageGradient: 'linear-gradient(135deg, #d32f2f, #f44336)'
    },
    {
      id: 3,
      slug: 'swiatek-quarto-rg-consecutivo',
      titulo: 'Iga Swiatek Faz História com Quarto Título Consecutivo em RG',
      resumo: 'Polonesa atropela adversárias e domina saibro parisiense.',
      categoria: 'Jogadores',
      data: '2024-06-08T00:00:00Z',
      autor: 'Ana Costa',
      conteudo: '<p><strong>Iga Swiatek</strong> conquistou seu quarto <strong>Roland Garros</strong> consecutivo, derrotando <strong>Jasmine Paolini</strong> por 6-2, 6-1 na final. A polonesa de 23 anos é agora a maior dominadora do saibro na era aberta.</p><p>Com 97% de aproveitamento no torneio, Swiatek não perdeu sets até a final, consolidando seu status de nº1 do mundo.</p>',
      imageGradient: 'linear-gradient(135deg, #e91e63, #ad1457)'
    },
    {
      id: 4,
      slug: 'djokovic-avanca-wimbledon-lesao',
      titulo: 'Djokovic Avança em Wimbledon Apesar de Lesão no Joelho',
      resumo: 'Sérvio supera Holger Rune e mira 25º Grand Slam.',
      categoria: 'Jogadores',
      data: '2024-07-10T00:00:00Z',
      autor: 'João Silva',
      conteudo: '<p>Com uma lesão no joelho direito, <strong>Novak Djokovic</strong> derrotou <strong>Holger Rune</strong> nas quartas de final de <strong>Wimbledon</strong>. O sérvio de 37 anos mostrou toda sua experiência para virar o jogo.</p><p>Djokovic agora sonha com o 25º título de Grand Slam, empatando recorde de Margaret Court.</p>',
      imageGradient: 'linear-gradient(135deg, #2196f3, #1976d2)'
    },
    {
      id: 5,
      slug: 'nadal-anuncia-aposentadoria',
      titulo: 'Rafael Nadal Anuncia Aposentadoria do Tênis Profissional',
      resumo: 'Rei do Saibro se despede após 22 anos de carreira gloriosa.',
      categoria: 'Jogadores',
      data: '2024-11-19T00:00:00Z',
      autor: 'Carlos Mendes',
      conteudo: '<p><strong>Rafael Nadal</strong>, 22 vezes campeão de Grand Slam, anunciou sua aposentadoria após as <strong>ATP Finals</strong>. O espanhol de 38 anos encerra uma carreira marcada por 14 Roland Garros.</p><p>\"Foi uma jornada incrível\", disse Nadal em coletiva emocionante. Fãs lotaram as redes com homenagens.</p>',
      imageGradient: 'linear-gradient(135deg, #c62828, #b71c1c)'
    },
    {
      id: 6,
      slug: 'babolat-pure-aero-rafa',
      titulo: 'Babolat Lança Pure Aero Rafa: A Raquete do Rei do Saibro',
      resumo: 'Nova versão inspirada em Nadal promete spin máximo.',
      categoria: 'Produtos',
      data: '2024-10-15T00:00:00Z',
      autor: 'Lucas Ferreira',
      conteudo: '<p>A <strong>Babolat</strong> revelou a <strong>Pure Aero Rafa</strong>, raquete assinatura de <strong>Rafael Nadal</strong>. Com padrão de cordas 16x19 e grafite mais rígido, foca em spin e potência.</p><p>Preço sugerido: R$1.399. Ideal para jogadores agressivos de fundo.</p>',
      imageGradient: 'linear-gradient(135deg, #ff5722, #e64a19)'
    },
    {
      id: 7,
      slug: 'nike-tenis-alcaraz',
      titulo: 'Nike Revela Tênis Exclusivo de Carlos Alcaraz para 2025',
      resumo: 'Air Zoom Vapor Cage 4 Alcaraz com tecnologia revolucionária.',
      categoria: 'Produtos',
      data: '2024-12-01T00:00:00Z',
      autor: 'Fernanda Lima',
      conteudo: '<p><strong>Nike</strong> lançou o tênis personalizado de <strong>Carlos Alcaraz</strong>, o <strong>Air Zoom Vapor Cage 4</strong>. Com placa de carbono e espuma ZoomX, oferece tração superior em todas superfícies.</p><p>Edição limitada custa US$180. Alcaraz usará no Australian Open 2025.</p>',
      imageGradient: 'linear-gradient(135deg, #000000, #333333)'
    },
    {
      id: 8,
      slug: 'sinner-ranking-1-atp',
      titulo: 'Sinner Assume o Topo do Ranking ATP pela Primeira Vez!',
      resumo: 'Italiano ultrapassa Alcaraz após Masters 1000 de Paris.',
      categoria: 'Rankings',
      data: '2024-11-18T00:00:00Z',
      autor: 'Roberto Gomes',
      conteudo: '<p><strong>Jannik Sinner</strong> é o novo nº1 do mundo no ATP! O italiano de 23 anos assumiu a liderança após vencer o Masters de Paris, ultrapassando <strong>Carlos Alcaraz</strong>.</p><p>Primeiro italiano no topo, Sinner tem 11.230 pontos contra 9.850 do espanhol.</p>',
      imageGradient: 'linear-gradient(135deg, #4caf50, #2e7d32)'
    },
    {
      id: 9,
      slug: 'previa-indian-wells-2025',
      titulo: 'Prévia Indian Wells 2025: Favoritos e Surpresas no Deserto',
      resumo: 'Sinner defende título, Alcaraz busca revanche.',
      categoria: 'Torneios',
      data: '2025-03-01T00:00:00Z',
      autor: 'Paula Rodrigues',
      conteudo: '<p>O <strong>Indian Wells 2025</strong> começa em março com <strong>Sinner</strong> como atual campeão. <strong>Alcaraz</strong> e <strong>Djokovic</strong> são favoritos no masculino, enquanto <strong>Swiatek</strong> domina o feminino.</p><p>Chave explosiva promete duelos antecipados entre top 5.</p>',
      imageGradient: 'linear-gradient(135deg, #ffeb3b, #fdd835)'
    },
    {
      id: 10,
      slug: 'gauff-defende-us-open',
      titulo: 'Coco Gauff Defende Título no US Open 2024 com Vitória Fácil',
      resumo: 'Americana avança às oitavas em Nova York.',
      categoria: 'Jogadores',
      data: '2024-09-01T00:00:00Z',
      autor: 'Thiago Barbosa',
      conteudo: '<p><strong>Coco Gauff</strong>, atual campeã, derrotou <strong>Laura Siegemund</strong> por 2-0 nas oitavas do <strong>US Open</strong>. A americana de 20 anos busca bicampeonato em casa.</p><p>Gauff impressiona com devoluções agressivas e cobertura de quadra impecável.</p>',
      imageGradient: 'linear-gradient(135deg, #00bcd4, #0097a7)'
    },
    {
      id: 11,
      slug: 'wilson-pro-staff-v14',
      titulo: 'Wilson Lança Pro Staff v14: A Raquete dos Lendas',
      resumo: 'Nova versão usada por Federer e agora Alcaraz.',
      categoria: 'Produtos',
      data: '2024-09-20T00:00:00Z',
      autor: 'Renata Souza',
      conteudo: '<p>A <strong>Wilson</strong> apresentou a <strong>Pro Staff 97 v14</strong>, com moldura mais fina e sweetspot expandido. Preço: R$1.499.</p><p>Ideal para jogadores de controle preciso, como <strong>Federer</strong> e <strong>Alcaraz</strong>.</p>',
      imageGradient: 'linear-gradient(135deg, #9e9e9e, #757575)'
    },
    {
      id: 12,
      slug: 'atp-finals-2024-turim',
      titulo: 'ATP Finals 2024 em Turim: Sinner Vence em Casa!',
      resumo: 'Italiano brilha no torneio dos melhores do ano.',
      categoria: 'Torneios',
      data: '2024-11-17T00:00:00Z',
      autor: 'Marcos Lima',
      conteudo: '<p><strong>Jannik Sinner</strong> conquistou as <strong>ATP Finals</strong> em Turim, Itália, derrotando <strong>Taylor Fritz</strong> na final. Público em êxtase com o herói local.</p><p>O torneio reuniu os top 8 do ano em round-robin emocionante.</p>',
      imageGradient: 'linear-gradient(135deg, #673ab7, #512da8)'
    }
  ];

  return Response.json(noticias);
}
EOF

# src/app/api/jogadores/route.js
cat << 'EOF' > src/app/api/jogadores/route.js
export async function GET() {
  const jogadores = [
    {
      id: 1,
      nome: 'Jannik Sinner',
      pais: '🇮🇹 Itália',
      ranking: 1,
      idade: 23,
      estilo: 'Agressivo de fundo, serviço potente',
      fotoGradient: 'linear-gradient(135deg, #ff6b35, #f7931e)'
    },
    {
      id: 2,
      nome: 'Carlos Alcaraz',
      pais: '🇪🇸 Espanha',
      ranking: 3,
      idade: 21,
      estilo: 'Todo-terreno, forehand explosivo',
      fotoGradient: 'linear-gradient(135deg, #d32f2f, #f44336)'
    },
    {
      id: 3,
      nome: 'Novak Djokovic',
      pais: '🇷🇸 Sérvia',
      ranking: 4,
      idade: 37,
      estilo: 'Defensivo perfeito, retorno letal',
      fotoGradient: 'linear-gradient(135deg, #2196f3, #1976d2)'
    },
    {
      id: 4,
      nome: 'Iga Swiatek',
      pais: '🇵🇱 Polônia',
      ranking: 1,
      idade: 23,
      estilo: 'Dominante no saibro, consistência incrível',
      fotoGradient: 'linear-gradient(135deg, #e91e63, #ad1457)'
    },
    {
      id: 5,
      nome: 'Coco Gauff',
      pais: '🇺🇸 EUA',
      ranking: 3,
      idade: 20,
      estilo: 'Velocidade e cobertura de quadra',
      fotoGradient: 'linear-gradient(135deg, #00bcd4, #0097a7)'
    },
    {
      id: 6,
      nome: 'Rafael Nadal',
      pais: '🇪🇸 Espanha',
      ranking: 'Retirado',
      idade: 38,
      estilo: 'Rei do saibro, topspin monstro',
      fotoGradient: 'linear-gradient(135deg, #c62828, #b71c1c)'
    },
    {
      id: 7,
      nome: 'Roger Federer',
      pais: '🇨🇭 Suíça',
      ranking: 'Retirado',
      idade: 43,
      estilo: 'Elegância e precisão',
      fotoGradient: 'linear-gradient(135deg, #ff9800, #f57c00)'
    },
    {
      id: 8,
      nome: 'Serena Williams',
      pais: '🇺🇸 EUA',
      ranking: 'Retirada',
      idade: 43,
      estilo: 'Potência pura, serviço devastador',
      fotoGradient: 'linear-gradient(135deg, #9c27b0, #7b1fa2)'
    },
    {
      id: 9,
      nome: 'João Fonseca',
      pais: '🇧🇷 Brasil',
      ranking: 166,
      idade: 17,
      estilo: 'Promessa brasileira, forehand potente',
      fotoGradient: 'linear-gradient(135deg, #00b140, #009c3b)'
    }
  ];

  return Response.json(jogadores);
}
EOF

# src/app/api/torneios/route.js
cat << 'EOF' > src/app/api/torneios/route.js
export async function GET() {
  const torneios = [
    {
      id: 1,
      nome: 'Australian Open',
      data: '13/01 - 28/01/2025',
      superficie: 'Dura',
      campeaoAtual: { masc: 'Sinner', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 2,
      nome: 'Roland Garros',
      data: '25/05 - 09/06/2024',
      superficie: 'Saibro',
      campeaoAtual: { masc: 'Alcaraz', fem: 'Swiatek' },
      status: 'Encerrado'
    },
    {
      id: 3,
      nome: 'Wimbledon',
      data: '01/07 - 14/07/2024',
      superficie: 'Grama',
      campeaoAtual: { masc: 'Alcaraz', fem: 'Krejcikova' },
      status: 'Encerrado'
    },
    {
      id: 4,
      nome: 'US Open',
      data: '26/08 - 08/09/2024',
      superficie: 'Dura',
      campeaoAtual: { masc: 'Sinner', fem: 'Gauff' },
      status: 'Encerrado'
    },
    {
      id: 5,
      nome: 'Indian Wells',
      data: '06/03 - 16/03/2025',
      superficie: 'Dura',
      campeaoAtual: { masc: 'Sinner', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 6,
      nome: 'Miami Open',
      data: '17/03 - 30/03/2025',
      superficie: 'Dura',
      campeaoAtual: { masc: 'Sinner', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 7,
      nome: 'Monte Carlo',
      data: '06/04 - 13/04/2025',
      superficie: 'Saibro',
      campeaoAtual: { masc: 'Tsitsipas', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 8,
      nome: 'Madrid Open',
      data: '25/04 - 04/05/2025',
      superficie: 'Saibro',
      campeaoAtual: { masc: 'Alcaraz', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 9,
      nome: 'Italian Open Roma',
      data: '07/05 - 18/05/2025',
      superficie: 'Saibro',
      campeaoAtual: { masc: 'Alcaraz', fem: 'Swiatek' },
      status: 'Próximo'
    },
    {
      id: 10,
      nome: 'Canada Open',
      data: '05/08 - 17/08/2025',
      superficie: 'Dura',
      campeaoAtual: { masc: 'Sinner', fem: 'Gauff' },
      status: 'Próximo'
    }
  ];

  return Response.json(torneios);
}
EOF

# src/app/api/rankings/route.js
cat << 'EOF' > src/app/api/rankings/route.js
export async function GET() {
  const data = {
    rankingATP: [
      { posicao: 1, nome: 'Jannik Sinner', pais: '🇮🇹', pontos: 11230, variacao: 'manteve' },
      { posicao: 2, nome: 'Carlos Alcaraz', pais: '🇪🇸', pontos: 9850, variacao: 'subiu' },
      { posicao: 3, nome: 'Novak Djokovic', pais: '🇷🇸', pontos: 7640, variacao: 'desceu' },
      { posicao: 4, nome: 'Alexander Zverev', pais: '🇩🇪', pontos: 6520, variacao: 'subiu' },
      { posicao: 5, nome: 'Daniil Medvedev', pais: '🇷🇺', pontos: 5980, variacao: 'desceu' },
      { posicao: 6, nome: 'Andrey Rublev', pais: '🇷🇺', pontos: 4870, variacao: 'manteve' },
      { posicao: 7, nome: 'Taylor Fritz', pais: '🇺🇸', pontos: 4560, variacao: 'subiu' },
      { posicao: 8, nome: 'Casper Ruud', pais: '🇳🇴', pontos: 4320, variacao: 'desceu' },
      { posicao: 9, nome: 'Holger Rune', pais: '🇩🇰', pontos: 3980, variacao: 'subiu' },
      { posicao: 10, nome: 'Stefanos Tsitsipas', pais: '🇬🇷', pontos: 3650, variacao: 'desceu' }
    ],
    rankingWTA: [
      { posicao: 1, nome: 'Iga Swiatek', pais: '🇵🇱', pontos: 10895, variacao: 'manteve' },
      { posicao: 2, nome: 'Coco Gauff', pais: '🇺🇸', pontos: 8540, variacao: 'subiu' },
      { posicao: 3, nome: 'Aryna Sabalenka', pais: '🇧🇾', pontos: 7320, variacao: 'desceu' },
      { posicao: 4, nome: 'Elena Rybakina', pais: '🇰🇿', pontos: 6890, variacao: 'subiu' },
      { posicao: 5, nome: 'Jessica Pegula', pais: '🇺🇸', pontos: 5670, variacao: 'desceu' }
    ]
  };

  return Response.json(data);
}
EOF

# src/app/api/produtos/route.js
cat << 'EOF' > src/app/api/produtos/route.js
export async function GET() {
  const produtos = [
    {
      id: 1,
      nome: 'Pure Drive 2024',
      marca: 'Babolat',
      preco: 1299,
      descricao: 'Potência e conforto para todos os níveis.',
      tag: 'Popular',
      gradient: 'linear-gradient(135deg, #ff5722, #e64a19)'
    },
    {
      id: 2,
      nome: 'Pro Staff 97 v14',
      marca: 'Wilson',
      preco: 1499,
      descricao: 'Controle preciso para jogadores avançados.',
      tag: 'Clássico',
      gradient: 'linear-gradient(135deg, #9e9e9e, #757575)'
    },
    {
      id: 3,
      nome: 'Speed MP 2024',
      marca: 'Head',
      preco: 1199,
      descricao: 'Velocidade e manobrabilidade extrema.',
      tag: 'Lançamento',
      gradient: 'linear-gradient(135deg, #00bcd4, #0097a7)'
    },
    {
      id: 4,
      nome: 'EZONE 98',
      marca: 'Yonex',
      preco: 1399,
      descricao: 'Equilíbrio perfeito de potência e spin.',
      tag: 'Popular',
      gradient: 'linear-gradient(135deg, #673ab7, #512da8)'
    },
    {
      id: 5,
      nome: 'Air Zoom Vapor Pro 2',
      marca: 'Nike',
      preco: 899,
      descricao: 'Tração e amortecimento para quadras rápidas.',
      tag: 'Popular',
      gradient: 'linear-gradient(135deg, #000000, #333333)'
    },
    {
      id: 6,
      nome: 'Barricade 13',
      marca: 'Adidas',
      preco: 949,
      descricao: 'Durabilidade e suporte lateral reforçado.',
      tag: 'Clássico',
      gradient: 'linear-gradient(135deg, #1976d2, #0d47a1)'
    },
    {
      id: 7,
      nome: 'Court FF 3',
      marca: 'Asics',
      preco: 799,
      descricao: 'Leveza e propulsão FlyteFoam.',
      tag: 'Lançamento',
      gradient: 'linear-gradient(135deg, #ff9800, #f57c00)'
    },
    {
      id: 8,
      nome: 'Pure Aero',
      marca: 'Babolat',
      preco: 1329,
      descricao: 'Spin máximo inspirado em Nadal.',
      tag: 'Popular',
      gradient: 'linear-gradient(135deg, #c62828, #b71c1c)'
    },
    {
      id: 9,
      nome: 'Clash 100',
      marca: 'Wilson',
      preco: 1099,
      descricao: 'Flexibilidade e conforto para braços sensíveis.',
      tag: 'Clássico',
      gradient: 'linear-gradient(135deg, #4caf50, #2e7d32)'
    },
    {
      id: 10,
      nome: 'Instinct MP',
      marca: 'Head',
      preco: 1149,
      descricao: 'Potência controlada para intermediários.',
      tag: 'Lançamento',
      gradient: 'linear-gradient(135deg, #e91e63, #ad1457)'
    }
  ];

  return Response.json(produtos);
}
EOF

# src/components/Header.js
cat << 'EOF' > src/components/Header.js
'use client'
import { useState } from 'react'
import Link from 'next/link'

export default function Header() {
  const [mobileOpen, setMobileOpen] = useState(false)

  return (
    <header className="header">
      <div className="container">
        <Link href="/" className="logo">MatchPoint</Link>
        <nav className={`nav ${mobileOpen ? 'open' : ''}`}>
          <Link href="/">Home</Link>
          <Link href="/jogadores">Jogadores</Link>
          <Link href="/torneios">Torneios</Link>
          <Link href="/rankings">Rankings</Link>
          <Link href="/produtos">Produtos</Link>
        </nav>
        <input type="search" className="search-bar" placeholder="Buscar notícias..." />
        <button className="hamburger" onClick={() => setMobileOpen(!mobileOpen)}>
          <span></span><span></span><span></span>
        </button>
      </div>
    </header>
  )
}
EOF

# src/components/Footer.js
cat << 'EOF' > src/components/Footer.js
export default function Footer() {
  return (
    <footer className="footer">
      <div className="container">
        <div className="logo">MatchPoint</div>
        <div className="links">
          <a href="/">Home</a>
          <a href="/jogadores">Jogadores</a>
          <a href="/torneios">Torneios</a>
          <a href="/rankings">Rankings</a>
          <a href="/produtos">Produtos</a>
        </div>
        <div className="social">
          <a href="#">Facebook</a>
          <a href="#">Instagram</a>
          <a href="#">Twitter</a>
        </div>
        <div className="newsletter">
          <input type="email" placeholder="Email para newsletter" />
          <button>Inscrever</button>
        </div>
        <p>&copy; 2025 MatchPoint Tennis News. Todos os direitos reservados.</p>
      </div>
    </footer>
  )
}
EOF

# src/components/NewsCard.js
cat << 'EOF' > src/components/NewsCard.js
import Link from 'next/link'

export default function NewsCard({ noticia, index = 0 }) {
  return (
    <Link href={`/noticia/${noticia.slug}`} className="news-card card" style={{ animationDelay: `${0.1 * index}s` }}>
      <div className="card-image" style={{ backgroundImage: noticia.imageGradient }} />
      <div className="card-content">
        <span className={`tag tag-${noticia.categoria.toLowerCase()}`}>{noticia.categoria}</span>
        <h3>{noticia.titulo}</h3>
        <p>{noticia.resumo}</p>
        <time>{new Date(noticia.data).toLocaleDateString('pt-BR')}</time>
      </div>
    </Link>
  )
}
EOF

# src/components/PlayerCard.js
cat << 'EOF' > src/components/PlayerCard.js
export default function PlayerCard({ jogador, index = 0 }) {
  return (
    <div className="player-card card" style={{ animationDelay: `${0.1 * index}s` }}>
      <div className="player-image" style={{ backgroundImage: jogador.fotoGradient }} />
      <div className="player-info card-content">
        <h3>{jogador.nome}</h3>
        <p>País: {jogador.pais}</p>
        <p>Ranking: #{jogador.ranking}</p>
        <p>Idade: {jogador.idade} anos</p>
        <p>{jogador.estilo}</p>
      </div>
    </div>
  )
}
EOF

# src/components/TournamentCard.js
cat << 'EOF' > src/components/TournamentCard.js
export default function TournamentCard({ torneio, index = 0 }) {
  return (
    <div className="tournament-card card" style={{ animationDelay: `${0.1 * index}s` }}>
      <div className="tournament-header" style={{ background: 'linear-gradient(135deg, #1b5e20, #2e7d32)' }}>
        <h3>{torneio.nome}</h3>
        <span className={`status status-${torneio.status.toLowerCase().replace(/ /g, '-')}`}>{torneio.status}</span>
      </div>
      <div className="card-content">
        <p><strong>Data:</strong> {torneio.data}</p>
        <p><strong>Superfície:</strong> {torneio.superficie}</p>
        <p><strong>Campeão:</strong> {torneio.campeaoAtual.masc} / {torneio.campeaoAtual.fem}</p>
      </div>
    </div>
  )
}
EOF

# src/components/ProductCard.js
cat << 'EOF' > src/components/ProductCard.js
export default function ProductCard({ produto, index = 0 }) {
  return (
    <div className="product-card card" style={{ animationDelay: `${0.1 * index}s` }}>
      <div className="product-image" style={{ backgroundImage: produto.gradient }} />
      <div className="product-content card-content">
        <span className={`tag tag-${produto.tag.toLowerCase()}`}>{produto.tag}</span>
        <h3>{produto.nome}</h3>
        <p className="marca">{produto.marca}</p>
        <p className="preco">R$ {produto.preco.toLocaleString('pt-BR')}</p>
        <p>{produto.descricao}</p>
      </div>
    </div>
  )
}
EOF

echo "✅ Todos os arquivos criados!"

echo "📦 Instalando dependências..."
npm install

echo "🚀 Projeto pronto!"

read -p "Quer que eu crie o repositório Git e prepare para deploy na Vercel? (s/n): " resposta

if [[ "$resposta" =~ ^[Ss]$ ]]; then
  echo "Inicializando Git..."
  git init
  git add .
  git commit -m "Commit inicial: Site MatchPoint Tennis News completo e funcional"
  echo "✅ Git inicializado e primeiro commit feito!"
  echo "\n📋 INSTRUÇÕES PARA DEPLOY NA VERCEL:\n"
  echo "1. Crie um novo repositório no GitHub chamado 'matchpoint-tennis-news' (público)."
  echo "2. Adicione o remote: git remote add origin https://github.com/SEU_USUARIO/matchpoint-tennis-news.git"
  echo "3. Push: git branch -M main && git push -u origin main"
  echo "4. Acesse vercel.com, faça login, clique 'New Project', import o repo do GitHub."
  echo "5. Configure: Framework Preset = Next.js, Root = ./, Build = npm run build, Output = .next"
  echo "6. Deploy automático! O site estará live em vercel.app"
else
  echo "Ok, pulei Git. Você pode fazer manualmente: git init && git add . && git commit -m 'init'"
fi

echo "\n🎉 PRONTO!"
echo "Para testar localmente:"
echo "npm run dev"
echo "Acesse: http://localhost:3000"
echo "\nPasta do projeto: $(pwd)"
