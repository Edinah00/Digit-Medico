
<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accueil</title>
</head>
<body>

<form method="POST" enctype="multipart/form-data"
      action="${pageContext.request.contextPath}/produit/save">
    <input name="titre">
    <input type="file" name="fichier">
    <button type="submit">Enregistrer</button>
</form>
</body>
</html>