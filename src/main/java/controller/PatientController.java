package controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;

import mg.itu.FrameworkEwin.annotations.controllers.MonControleur;
import mg.itu.FrameworkEwin.annotations.methods.URLMapping;
import mg.itu.FrameworkEwin.models.ModelAndView;
import service.PatientService;
import model.Patient;
@MonControleur
public class PatientController {

    @Autowired
    private PatientService service;

    @URLMapping(url="/patient/form", method="GET")
    public ModelAndView form() {
        ModelAndView mv = new ModelAndView();
        mv.setViewName("patient-form");
        return mv;
    }

    @URLMapping(url="/patient/modifier", method="GET")
    public ModelAndView formulaireModification(int id) {
        ModelAndView mv = new ModelAndView();
        mv.setAttribute("patient", service.trouver(id));
        mv.setViewName("patient-form");
        return mv;
    }

    @URLMapping(url="/patient/liste", method="GET")
    public ModelAndView lister() {
        ModelAndView mv = new ModelAndView();
        List<Patient> liste = service.liste();
        mv.setAttribute("patients", liste);
        mv.setViewName("patients");
        return mv;
    }
    @URLMapping(url="/patient/save", method="POST")
    public ModelAndView save(Patient patient) {
        ModelAndView mv = new ModelAndView();
        service.save(patient);
        mv.setViewName("redirect:/patient/liste");
        return mv;
    }

    @URLMapping(url="/patient/update", method="POST")
    public ModelAndView update(Patient patient) {
        service.modifier(patient);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("redirect:/patient/liste");
        return mv;
    }

    @URLMapping(url="/patient/supprimer", method="POST")
    public ModelAndView supprimer(int id) {
        service.supprimer(id);
        ModelAndView mv = new ModelAndView();
        mv.setViewName("redirect:/patient/liste");
        return mv;
    }
}
