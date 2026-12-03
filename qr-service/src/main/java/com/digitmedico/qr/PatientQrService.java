package com.digitmedico.qr;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.client.j2se.MatrixToImageWriter;
import com.google.zxing.qrcode.decoder.ErrorCorrectionLevel;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
public class PatientQrService {
    private final JdbcTemplate jdbc;
    private final Path root = Path.of(QrServiceConfiguration.setting("QR_STORAGE", "/usr/local/cdn"));
    private final String patientPage = QrServiceConfiguration.setting(
            "PATIENT_PAGE_URL", "http://localhost/patient.php?id=");

    public PatientQrService(JdbcTemplate jdbc) {
        this.jdbc = jdbc;
    }

    public void generateMissingCodes() {
        List<Integer> patientIds = jdbc.query("SELECT id FROM patient", (rs, row) -> rs.getInt("id"));
        for (int id : patientIds) {
            Path file = root.resolve(String.valueOf(id)).resolve("qrcode").resolve(id + "-qrcode.jpeg");
            if (Files.exists(file)) {
                System.out.println("QR déjà présent : " + file);
                continue;
            }
            try {
                Files.createDirectories(file.getParent());
                Map<EncodeHintType, Object> hints = new HashMap<>();
                hints.put(EncodeHintType.ERROR_CORRECTION, ErrorCorrectionLevel.M);
                hints.put(EncodeHintType.MARGIN, 2);
                var matrix = new MultiFormatWriter().encode(
                        patientPage + id, BarcodeFormat.QR_CODE, 400, 400, hints);
                MatrixToImageWriter.writeToPath(matrix, "JPEG", file);
                System.out.println("QR créé : " + file);
            } catch (Exception e) {
                throw new IllegalStateException("Impossible de générer le QR du patient " + id, e);
            }
        }
    }
}
