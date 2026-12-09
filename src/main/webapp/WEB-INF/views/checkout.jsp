<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Finalizar Pedido - Loja Web</title>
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
            <a href="${pageContext.request.contextPath}/carrinho" class="active">Carrinho</a>
            <span class="usuario-boas-vindas">Olá, <c:out value="${sessionScope.usuarioLogado.nome}" /></span>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Sair</a>
        </nav>
    </div>
</header>

<main class="container">

    <h1>Finalizar pedido</h1>
    <p>Confira os dados antes de confirmar a compra.</p>

    <c:if test="${not empty erro}">
        <div class="mensagem erro"><c:out value="${erro}" /></div>
    </c:if>

    <section class="card">
        <h3>Cliente</h3>
        <p><strong>Nome:</strong> <c:out value="${sessionScope.usuarioLogado.nome}" /></p>
        <p><strong>E-mail:</strong> <c:out value="${sessionScope.usuarioLogado.email}" /></p>
    </section>

    <section class="card">
        <h3>Itens do pedido</h3>

        <table class="cart-table">
            <thead>
                <tr>
                    <th>Produto</th>
                    <th>Quantidade</th>
                    <th>Preço</th>
                    <th>Subtotal</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="item" items="${sessionScope.carrinho}">
                    <tr>
                        <td><c:out value="${item.produto.nome}" /></td>
                        <td><c:out value="${item.quantidade}" /></td>
                        <td><fmt:formatNumber value="${item.produto.preco}" type="currency" currencySymbol="R$ " /></td>
                        <td><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="R$ " /></td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>

        <p>
            <strong>Total do pedido:</strong>
            <fmt:formatNumber value="${valorTotal}" type="currency" currencySymbol="R$ " />
        </p>
    </section>

    <form action="${pageContext.request.contextPath}/pedidos" method="post">
        <button class="btn btn-primary" type="submit">Confirmar pedido</button>
    </form>

    <p><a href="${pageContext.request.contextPath}/carrinho">Voltar ao carrinho</a></p>

</main>

<footer class="footer">
    <div class="container">Programação para Web I</div>
</footer>

</body>
</html>