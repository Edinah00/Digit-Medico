package service;
import model.Patient;
import java.util.List;
import repository.PatientRepository;
import org.springframework.stereotype.Service;

@Service
public class PatientService {
    private final PatientRepository repo;

    public PatientService(PatientRepository repo) {
        this.repo = repo;
    }

    public List<Patient> liste(){
        return repo.getAll();
    }
    public void save(Patient patient) {
        repo.save(patient);
    }
    public Patient trouver(int id) { return repo.getById(id); }
    public void modifier(Patient patient) { repo.update(patient); }
    public void supprimer(int id) { repo.delete(id); }
}
