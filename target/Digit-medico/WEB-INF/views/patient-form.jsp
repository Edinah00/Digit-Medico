<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.Patient" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    boolean edition = patient != null;
    String action = edition ? "modifier" : "creer";
    String error = (String) request.getAttribute("error");
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><%= edition ? "Modifier" : "Créer" %> un patient</title>
    <style>
        body{font-family:Arial,sans-serif;background:#f4f7fb;color:#243247;margin:0;padding:36px}
        main{max-width:700px;margin:auto;background:white;padding:28px;border-radius:12px;box-shadow:0 5px 20px #17324d14}
        h1{color:#164e75;margin-top:0}.grid{display:grid;grid-template-columns:1fr 1fr;gap:16px}
        label{display:block;font-weight:600;margin-bottom:6px}input,select,textarea{box-sizing:border-box;width:100%;padding:10px;border:1px solid #cbd5e1;border-radius:6px}
        .field{margin-bottom:16px}.wide{grid-column:1/-1}button{background:#087e8b;color:white;border:0;border-radius:6px;padding:11px 16px;cursor:pointer}
        a{color:#087e8b;margin-left:12px}.error{color:#b42318;background:#fff0ef;padding:10px;border-radius:6px}
    </style>
</head>
<body><main>
    <h1><%= edition ? "Modifier le patient" : "Nouveau patient" %></h1>
    <% if (error != null) { %><p class="error"><%= error %></p><% } %>
    <form method="post" action="${pageContext.request.contextPath}/patients/<%= action %>">
        <% if (edition) { %><input type="hidden" name="id" value="<%= patient.getId() %>"><% } %>
        <div class="grid">
            <% if (!edition) { %>
                <div class="field"><label for="login">Nom d'utilisateur</label><input id="login" name="login" required maxlength="50"></div>
                <div class="field"><label for="motDePasse">Mot de passe</label><input id="motDePasse" name="motDePasse" type="password" required minlength="8"></div>
            <% } %>
            <div class="field"><label for="nom">Nom</label><input id="nom" name="nom" required maxlength="100" value="<%= edition ? patient.getNom() : "" %>"></div>
            <div class="field"><label for="prenom">Prénom</label><input id="prenom" name="prenom" required maxlength="100" value="<%= edition ? patient.getPrenom() : "" %>"></div>
            <div class="field"><label for="dateNaissance">Date de naissance</label><input id="dateNaissance" name="dateNaissance" type="date" required value="<%= edition ? patient.getDateNaissance() : "" %>"></div>
            <div class="field"><label for="sexe">Sexe</label><select id="sexe" name="sexe" required>
                <option value="">Choisir...</option>
                <option value="F" <%= edition && "F".equals(patient.getSexe()) ? "selected" : "" %>>Féminin</option>
                <option value="M" <%= edition && "M".equals(patient.getSexe()) ? "selected" : "" %>>Masculin</option>
                <option value="Autre" <%= edition && "Autre".equals(patient.getSexe()) ? "selected" : "" %>>Autre</option>
            </select></div>
            <div class="field"><label for="telephone">Téléphone</label><input id="telephone" name="telephone" maxlength="30" value="<%= edition && patient.getTelephone() != null ? patient.getTelephone() : "" %>"></div>
            <div class="field"><label for="email">Email</label><input id="email" name="email" type="email" required maxlength="150" value="<%= edition ? patient.getEmail() : "" %>"></div>
            <div class="field wide"><label for="adresse">Adresse</label><textarea id="adresse" name="adresse" rows="3" maxlength="255"><%= edition && patient.getAdresse() != null ? patient.getAdresse() : "" %></textarea></div>
        </div>
        <button type="submit"><%= edition ? "Enregistrer les modifications" : "Créer le patient" %></button>
        <a href="${pageContext.request.contextPath}/patients">Annuler</a>
    </form>
</main></body>
</html>
