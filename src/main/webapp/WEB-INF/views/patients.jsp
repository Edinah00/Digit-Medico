<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List, model.Patient" %>
<%
    List<Patient> patients = (List<Patient>) request.getAttribute("patients");
    String context = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Patients</title>
    <style>
        body{font-family:Arial,sans-serif;margin:32px;background:#f5f7fa;color:#243247}
        main{max-width:1100px;margin:auto;background:white;padding:24px;border-radius:8px}
        table{width:100%;border-collapse:collapse;margin-top:20px}
        th,td{padding:10px;border-bottom:1px solid #ddd;text-align:left}
        a,button{color:#087e8b}button{border:0;background:none;text-decoration:underline;cursor:pointer;font:inherit}
        .actions{display:flex;gap:12px;align-items:center}
    </style>
</head>
<body><main>
    <h1>Patients</h1>
    <a href="<%= context %>/patient/form">Ajouter un patient</a>
    <table>
        <thead><tr><th>Nom</th><th>Prénom</th><th>Date de naissance</th><th>Sexe</th><th>Téléphone</th><th>Email</th><th>Actions</th></tr></thead>
        <tbody>
        <% if (patients != null) for (Patient patient : patients) { %>
            <tr>
                <td><%= patient.getNom() %></td><td><%= patient.getPrenom() %></td>
                <td><%= patient.getDateNaissance() %></td><td><%= patient.getSexe() %></td>
                <td><%= patient.getTelephone() == null ? "" : patient.getTelephone() %></td><td><%= patient.getEmail() %></td>
                <td><div class="actions">
                    <a href="<%= context %>/patient/modifier?id=<%= patient.getId() %>">Modifier</a>
                    <form method="post" action="<%= context %>/patient/supprimer" onsubmit="return confirm('Supprimer ce patient ?')">
                        <input type="hidden" name="id" value="<%= patient.getId() %>">
                        <button type="submit">Supprimer</button>
                    </form>
                </div></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</main></body>
</html>
