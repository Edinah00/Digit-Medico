package model;

public class Patient {
    private int id;
    private String nom;
    private String prenom;
    private String dateNaissance;
    private String sexe;
    private String situationMaritale;
    private String telephone;
    private String adresse;
    private String email;
    public Patient() {}
    public Patient(int id, String nom, String prenom, String dateNaissance, String sexe,
                   String situationMaritale, String telephone, String adresse, String email) {
        this.id = id;
        this.nom = nom;
        this.prenom = prenom;
        this.dateNaissance = dateNaissance;
        this.sexe = sexe;
        this.situationMaritale = situationMaritale;
        this.telephone = telephone;
        this.adresse = adresse;
        this.email = email;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public String getNom() { return nom; }
    public String getPrenom() { return prenom; }
    public String getDateNaissance() { return dateNaissance; }
    public String getSexe() { return sexe; }
    public String getSituationMaritale() { return situationMaritale; }
    public String getTelephone() { return telephone; }
    public String getAdresse() { return adresse; }
    public String getEmail() { return email; }
    public void setNom(String nom) { this.nom = nom; }
    public void setPrenom(String prenom) { this.prenom = prenom; }
    public void setDateNaissance(String dateNaissance) { this.dateNaissance = dateNaissance; }
    public void setSexe(String sexe) { this.sexe = sexe; }
    public void setSituationMaritale(String situationMaritale) { this.situationMaritale = situationMaritale; }
    public void setTelephone(String telephone) { this.telephone = telephone; }
    public void setAdresse(String adresse) { this.adresse = adresse; }
    public void setEmail(String email) { this.email = email; }
}
