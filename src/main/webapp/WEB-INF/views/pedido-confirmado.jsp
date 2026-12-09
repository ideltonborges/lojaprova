<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pedido Confirmado - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

<header class="header">
    <div class="container nav-container">
        <div>
            <a href="${pageContext.request.contextPath}/" class="logo">Loja Web</a>
            <span class="subtitulo-header">Programação para Web I</span>
        </div>
        <nav class="nav-links">
            <a href="${pageContext.request.contextPath}/">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
            <span class="usuario-boas-vindas">Olá, <c:out value="${sessionScope.usuarioLogado.nome}" /></span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Sair</a>
        </nav>
    </div>
</header>

<main class="container">
    <h1>Pedido confirmado!</h1>
    <div class="mensagem sucesso">
        Pedido nº <strong><c:out value="${pedido.id}" /></strong> registrado em
        <fmt:formatDate value="${pedido.dataHora}" pattern="dd/MM/yyyy HH:mm" timeZone="America/Sao_Paulo" />.
    </div>
    <p>
        Total: <strong><fmt:formatNumber value="${pedido.total}" type="currency" currencySymbol="R$ " /></strong>
    </p>
    <a href="${pageContext.request.contextPath}/produtos" class="btn btn-primary">Continuar comprando</a>
</main>

<footer class="footer">
    <div class="container">Programação para Web I</div>
</footer>

</body>
</html>