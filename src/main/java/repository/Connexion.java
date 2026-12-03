package repository;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import org.springframework.stereotype.Component;

@Component
public class Connexion {
    private final String url = "jdbc:mysql://localhost:3306/Medecine";
    private final String user = "root";
    private final String mdp = "";

    public Connection get() throws SQLException {
        return DriverManager.getConnection(url, user, mdp);
    }
}