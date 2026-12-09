<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Página Inicial - Loja Web</title>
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
            <a href="${pageContext.request.contextPath}/" class="active">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
            
            <c:choose>
                <c:when test="${not empty sessionScope.usuarioLogado}">
                    <span class="usuario-boas-vindas">Olá, <c:out value="${sessionScope.usuarioLogado.nome}" /></span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Sair</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/login" class="btn btn-primary btn-sm">Entrar</a>
                </c:otherwise>
            </c:choose>
        </nav>
    </div>
</header>

<main class="container">
    <section class="hero">
        <h2>Sua loja de equipamentos de informática</h2>
        <p>Encontre os melhores produtos com as melhores condições.</p>
        <div class="hero-botoes">
            <a href="${pageContext.request.contextPath}/produtos" class="btn btn-primary">Ver produtos</a>
            <a href="${pageContext.request.contextPath}/carrinho" class="btn btn-secondary">Meu carrinho</a>
        </div>
    </section>
</main>

<footer class="footer">
    <div class="container">
        Programação para Web I
        <br>
        Aplicação iniciada em:
        <fmt:formatDate value="${applicationScope.inicioAplicacao}"
                        pattern="dd/MM/yyyy HH:mm:ss" timeZone="America/Sao_Paulo" />
        &nbsp;|&nbsp;
        Sessões ativas: <c:out value="${applicationScope.sessoesAtivas}" />
    </div>
</footer>

</body>
</html>