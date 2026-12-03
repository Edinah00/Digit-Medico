<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accueil</title>
</head>
<body>

<form method="POST" action="${pageContext.request.contextPath}/save">
    <input name="nom">
    <input name="mail">
    <input name="age">
    <button type="submit">Enregistrer</button>
</form>

</body>
</html>