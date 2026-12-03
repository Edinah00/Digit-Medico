<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Accueil</title>
</head>
<body>

<!-- <form method="get" action="${pageContext.request.contextPath}/save">
    <input type="text" name="nom">
    <input type="text" name="mail">
</form> -->

<form method="POST" action="${pageContext.request.contextPath}/animals/save">
      <input name="nom">
  <input name="race">
 <button type="submit">Enregistrer</button>

</form>
</body>
</html>