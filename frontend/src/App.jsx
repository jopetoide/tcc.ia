import { BrowserRouter, Routes, Route, Navigate, Link } from "react-router-dom";
import { Container, Nav, Navbar } from "react-bootstrap";
import LoginPage from "./pages/LoginPage";
import MenuPage from "./pages/MenuPage";
import PedidoPage from "./pages/PedidoPage";

export default function App() {
  return (
    <BrowserRouter>
      <Navbar bg="dark" variant="dark" expand="lg">
        <Container>
          <Navbar.Brand as={Link} to="/">Pizzaria TCC</Navbar.Brand>
          <Nav className="ms-auto">
            <Nav.Link as={Link} to="/login">Login</Nav.Link>
            <Nav.Link as={Link} to="/menu">Cardápio</Nav.Link>
            <Nav.Link as={Link} to="/pedido">Pedido</Nav.Link>
          </Nav>
        </Container>
      </Navbar>
      <Container className="py-4">
        <Routes>
          <Route path="/" element={<Navigate to="/login" replace />} />
          <Route path="/login" element={<LoginPage />} />
          <Route path="/menu" element={<MenuPage />} />
          <Route path="/pedido" element={<PedidoPage />} />
        </Routes>
      </Container>
    </BrowserRouter>
  );
}
