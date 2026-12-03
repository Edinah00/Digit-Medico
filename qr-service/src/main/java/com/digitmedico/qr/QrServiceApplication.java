package com.digitmedico.qr;

import org.springframework.context.annotation.AnnotationConfigApplicationContext;

public class QrServiceApplication {
    public static void main(String[] args) {
        try (AnnotationConfigApplicationContext context =
                     new AnnotationConfigApplicationContext(QrServiceConfiguration.class)) {
            context.getBean(PatientQrService.class).generateMissingCodes();
        }
    }
}
