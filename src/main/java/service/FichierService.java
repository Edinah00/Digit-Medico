package service;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.UUID;
import mg.itu.FrameworkEwin.annotations.utils.FileManager;

public class FichierService {
    private static final Path DOSSIER = Path.of(System.getProperty("user.home"), "uploads");

    public String enregistrer(FileManager f) throws IOException {
        Files.createDirectories(DOSSIER);
        String nom = UUID.randomUUID() + "." + f.getExtension();
        Files.write(DOSSIER.resolve(nom), f.getBytes());
        return nom;
    }
}