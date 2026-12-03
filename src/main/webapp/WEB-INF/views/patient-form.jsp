<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="model.Patient" %>
<%
    Patient patient = (Patient) request.getAttribute("patient");
    boolean edition = patient != null;
    String context = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><%= edition ? "Modifier" : "Ajouter" %> un patient</title>
    <style>
        body{font-family:Arial,sans-serif;background:#f4f7fb;color:#243247;padding:32px}
        main{max-width:650px;margin:auto;background:white;padding:24px;border-radius:8px}
        label{display:block;margin:12px 0 5px}input,select,textarea{box-sizing:border-box;width:100%;padding:9px}
        button{margin-top:18px;padding:10px 16px;background:#087e8b;color:white;border:0;cursor:pointer}
    </style>
</head>
<body><main>
    <h1><%= edition ? "Modifier le patient" : "Ajouter un patient" %></h1>
    <form method="post" action="<%= context %><%= edition ? "/patient/update" : "/patient/save" %>">
        <% if (edition) { %><input type="hidden" name="id" value="<%= patient.getId() %>"><% } %>
        <label for="nom">Nom</label><input id="nom" name="nom" required value="<%= edition ? patient.getNom() : "" %>">
        <label for="prenom">Prénom</label><input id="prenom" name="prenom" required value="<%= edition ? patient.getPrenom() : "" %>">
        <label for="dateNaissance">Date de naissance</label><input id="dateNaissance" name="dateNaissance" type="date" required value="<%= edition ? patient.getDateNaissance() : "" %>">
        <label for="sexe">Sexe</label>
        <select id="sexe" name="sexe" required>
            <option value="">Choisir</option>
            <option value="Masculin" <%= edition && "Masculin".equals(patient.getSexe()) ? "selected" : "" %>>Masculin</option>
            <option value="Féminin" <%= edition && "Féminin".equals(patient.getSexe()) ? "selected" : "" %>>Féminin</option>
            <option value="Autre" <%= edition && "Autre".equals(patient.getSexe()) ? "selected" : "" %>>Autre</option>
        </select>
        <label for="situationMaritale">Situation maritale</label><input id="situationMaritale" name="situationMaritale" value="<%= edition && patient.getSituationMaritale() != null ? patient.getSituationMaritale() : "" %>">
        <label for="telephone">Téléphone</label><input id="telephone" name="telephone" value="<%= edition && patient.getTelephone() != null ? patient.getTelephone() : "" %>">
        <label for="adresse">Adresse</label><textarea id="adresse" name="adresse"><%= edition && patient.getAdresse() != null ? patient.getAdresse() : "" %></textarea>
        <label for="email">Email</label><input id="email" name="email" type="email" required value="<%= edition ? patient.getEmail() : "" %>">
        <button type="submit"><%= edition ? "Enregistrer" : "Créer" %></button>
        <a href="<%= context %>/patient/liste">Annuler</a>
    </form>
</main></body>
</html>
