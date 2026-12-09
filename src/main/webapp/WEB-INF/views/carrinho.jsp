<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <title>Seu Carrinho - TechStore</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <header class="header">
        <div class="container nav-container">
            <a href="${pageContext.request.contextPath}/" class="logo">Loja Web</a>
            <nav class="nav-links">
                <a href="${pageContext.request.contextPath}/">Início</a>
                <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
                <a href="${pageContext.request.contextPath}/carrinho" class="active">Carrinho</a>
                <c:if test="${not empty sessionScope.usuarioLogado}">
                    <span class="usuario-boas-vindas">Olá, <c:out value="${sessionScope.usuarioLogado.nome}" /></span>
                    <a href="${pageContext.request.contextPath}/logout" class="btn btn-danger btn-sm">Sair</a>
                </c:if>
            </nav>
        </div>
    </header>

    <main class="container">
        <h1>Seu Carrinho de Compras</h1>

        <c:choose>
            <c:when test="${empty carrinho}">
                <div class="empty-cart">
                    <p>Seu carrinho está vazio.</p>
                    <a href="${pageContext.request.contextPath}/produtos" class="btn btn-primary">Ver Produtos</a>
                </div>
            </c:when>
            <c:otherwise>
                <table class="cart-table">
                    <thead>
                        <tr>
                            <th>Produto</th>
                            <th>Preço Unitário</th>
                            <th>Quantidade</th>
                            <th>Subtotal</th>
                            <th>Ações</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="item" items="${carrinho}">
                            <tr>
                                <td><c:out value="${item.produto.nome}" /></td>
                                <td><fmt:formatNumber value="${item.produto.preco}" type="currency" currencySymbol="R$ " /></td>
                                <td><c:out value="${item.quantidade}" /></td>
                                <td><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="R$ " /></td>
                                <td>
                                    <button onclick="removerItem(${item.produto.id})" class="btn btn-danger">Remover</button>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>

                <div class="cart-summary">
                    <p>Total de Itens: <strong><c:out value="${quantidadeTotal}" /></strong></p>
                    <p>Valor Total: <strong><fmt:formatNumber value="${valorTotal}" type="currency" currencySymbol="R$ " /></strong></p>
                    
                    <div class="cart-actions">
                        <button onclick="limparCarrinho()" class="btn btn-secondary">Limpar Carrinho</button>
                        <a href="${pageContext.request.contextPath}/checkout" class="btn btn-primary">Finalizar compra</a>
                    </div>
                </div>
            </c:otherwise>
        </c:choose>
    </main>

    <script>
        function removerItem(id) {
            if (confirm('Deseja remover este item do carrinho?')) {
                fetch('${pageContext.request.contextPath}/carrinho/itens?id=' + id, {
                    method: 'DELETE'
                }).then(response => {
                    if (response.ok) {
                        window.location.reload();
                    } else {
                        alert('Erro ao remover o item.');
                    }
                });
            }
        }

        function limparCarrinho() {
            if (confirm('Deseja limpar todo o carrinho?')) {
                fetch('${pageContext.request.contextPath}/carrinho', {
                    method: 'DELETE'
                }).then(response => {
                    if (response.ok) {
                        window.location.reload();
                    } else {
                        alert('Erro ao limpar o carrinho.');
                    }
                });
            }
        }
    </script>
</body>
</html>
