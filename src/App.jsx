import { Routes, Route, Link } from 'react-router-dom'
import Login from './pages/Login'
import Comandas from './pages/Comandas'
import Cozinha from './pages/Cozinha'
import Cardapio from './pages/Cardapio'
import Relatorios from './pages/Relatorios'
import './App.css'

function App() {
  return (
    <>
      <nav>
        <Link to="/">Comandas</Link>
        <Link to="/cozinha">Cozinha</Link>
        <Link to="/cardapio">Cardápio</Link>
        <Link to="/relatorios">Relatórios</Link>
        <Link to="/login">Login</Link>
      </nav>
      <Routes>
        <Route path="/" element={<Comandas />} />
        <Route path="/cozinha" element={<Cozinha />} />
        <Route path="/cardapio" element={<Cardapio />} />
        <Route path="/relatorios" element={<Relatorios />} />
        <Route path="/login" element={<Login />} />
      </Routes>
    </>
  )
}

export default App
