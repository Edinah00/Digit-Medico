package repository;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import model.Patient;
import org.springframework.stereotype.Repository;

@Repository
public class PatientRepository {
    private final Connexion connexion;

    public PatientRepository(Connexion connexion) {
        this.connexion = connexion;
    }

    public List<Patient> getAll() {
        List<Patient> liste = new ArrayList<>();
        try (Connection c = connexion.get();
             PreparedStatement ps = c.prepareStatement("select * from patient");
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                liste.add(new Patient(
                    rs.getInt("id"), rs.getString("nom"), rs.getString("prenom"),
                    rs.getString("date_naissance"), rs.getString("sexe"),
                    rs.getString("situation_maritale"), rs.getString("telephone"),
                    rs.getString("adresse"), rs.getString("email")));
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return liste;
    }
    public void save(Patient patient) {
        try (Connection c = connexion.get();
             PreparedStatement ps = c.prepareStatement(
                 "insert into patient (nom, prenom, date_naissance, sexe, situation_maritale, telephone, adresse, email) values (?, ?, ?, ?, ?, ?, ?, ?)")) {
            ps.setString(1, patient.getNom());
            ps.setString(2, patient.getPrenom());
            ps.setString(3, patient.getDateNaissance());
            ps.setString(4, patient.getSexe());
            ps.setString(5, patient.getSituationMaritale());
            ps.setString(6, patient.getTelephone());
            ps.setString(7, patient.getAdresse());
            ps.setString(8, patient.getEmail());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public Patient getById(int id) {
        try (Connection c = connexion.get();
             PreparedStatement ps = c.prepareStatement("select * from patient where id = ?")) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Patient(rs.getInt("id"), rs.getString("nom"), rs.getString("prenom"),
                            rs.getString("date_naissance"), rs.getString("sexe"),
                            rs.getString("situation_maritale"), rs.getString("telephone"),
                            rs.getString("adresse"), rs.getString("email"));
                }
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
        return null;
    }

    public void update(Patient patient) {
        String sql = "update patient set nom=?, prenom=?, date_naissance=?, sexe=?, situation_maritale=?, telephone=?, adresse=?, email=? where id=?";
        try (Connection c = connexion.get(); PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, patient.getNom());
            ps.setString(2, patient.getPrenom());
            ps.setString(3, patient.getDateNaissance());
            ps.setString(4, patient.getSexe());
            ps.setString(5, patient.getSituationMaritale());
            ps.setString(6, patient.getTelephone());
            ps.setString(7, patient.getAdresse());
            ps.setString(8, patient.getEmail());
            ps.setInt(9, patient.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }

    public void delete(int id) {
        try (Connection c = connexion.get(); PreparedStatement ps = c.prepareStatement("delete from patient where id=?")) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }
    }
    
}
