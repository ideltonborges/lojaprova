<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Catálogo de Produtos - TechStore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <header class="header">
        <div class="container nav-container">
            <a href="${pageContext.request.contextPath}/" class="logo">Loja Web</a>
            <nav class="nav-links">
                <a href="${pageContext.request.contextPath}/">Início</a>
                <a href="${pageContext.request.contextPath}/produtos" class="active">Produtos</a>
                <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
                <c:if test="${not empty sessionScope.usuarioLogado}">
                    <span class="usuario-boas-vindas">Olá, <c:out value="${sessionScope.usuarioLogado.nome}" /></span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Sair</a>
                </c:if>
            </nav>
        </div>
    </header>

    <main class="container">
        <h1>Produtos Disponíveis</h1>
        <div class="product-grid">
            <c:forEach var="produto" items="${produtos}">
                <div class="product-card">
                    <h3><c:out value="${produto.nome}" /></h3>
                    <p class="description"><c:out value="${produto.descricao}" /></p>
                    <p class="price">
                        <fmt:formatNumber value="${produto.preco}" type="currency" currencySymbol="R$ " />
                    </p>
                    <form action="${pageContext.request.contextPath}/carrinho/itens" method="post">
                        <input type="hidden" name="id" value="${produto.id}" />
                        <button type="submit" class="btn btn-primary">Adicionar ao Carrinho</button>
                    </form>
                </div>
            </c:forEach>
        </div>
    </main>
</body>
</html>
