/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.PetServiceBean;
import ejb.VaccinationServiceBean;
import entity.Pets;
import entity.Vaccinations;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 *
 * @author User
 */
@WebServlet("/admin/vaccinations")
public class VaccinationServlet extends HttpServlet {

    @EJB
    private VaccinationServiceBean vaccinationBean;
    @EJB
    private PetServiceBean petService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {

            case "delete":
                int deleteId = Integer.parseInt(request.getParameter("id"));
                vaccinationBean.deleteVaccination(deleteId);
                response.sendRedirect("vaccinations");
                break;

            case "edit":
                int editId = Integer.parseInt(request.getParameter("id"));
                Vaccinations editVac = vaccinationBean.findById(editId);

                request.setAttribute("vacEdit", editVac);
                request.setAttribute("vaccinations", vaccinationBean.findAll());
                request.setAttribute("pets", petService.findAllPets());
                request.getRequestDispatcher("/admin/vaccination.jsp")
                        .forward(request, response);
                break;

            default:
                request.setAttribute("vaccinations", vaccinationBean.findAll());
                request.setAttribute("pets", petService.findAllPets());
                request.getRequestDispatcher("/admin/vaccination.jsp")
                        .forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("vaccinationId");

        try {
            int petId = Integer.parseInt(request.getParameter("petId"));
            String vaccineName = request.getParameter("vaccineName");
            String vetName = request.getParameter("veterinarianName");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            Date vacDate = sdf.parse(request.getParameter("vaccinationDate"));
            Date dueDate = sdf.parse(request.getParameter("nextDueDate"));

            // ✅ 1. VALIDATION GOES HERE (IMPORTANT)
            if (vaccineName == null || vaccineName.trim().isEmpty()) {
                throw new IllegalArgumentException("Vaccine type is required");
            }

            Vaccinations.VaccineType vaccineEnum;
            try {
                vaccineEnum = Vaccinations.VaccineType.valueOf(vaccineName);
            } catch (IllegalArgumentException ex) {
                throw new IllegalArgumentException("Invalid vaccine type: " + vaccineName);
            }

            Pets pet = new Pets();
            pet.setPetId(petId);

            Vaccinations v = (id == null || id.isEmpty())
                    ? new Vaccinations()
                    : vaccinationBean.findById(Integer.parseInt(id));

            v.setPetId(pet);
            v.setVaccineName(vaccineEnum); 
            v.setVeterinarianName(vetName);
            v.setVaccinationDate(vacDate);
            v.setNextDueDate(dueDate);

            if (id == null || id.isEmpty()) {
                vaccinationBean.createVaccination(v);
            } else {
                vaccinationBean.updateVaccination(v);
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
        } catch (ParseException ex) {
            Logger.getLogger(VaccinationServlet.class.getName()).log(Level.SEVERE, null, ex);
        } catch (IllegalArgumentException ex) {
            // ✅ send error back to JSP
            request.setAttribute("error", ex.getMessage());

            request.setAttribute("vaccinations", vaccinationBean.findAll());
            request.setAttribute("pets", petService.findAllPets());

            request.getRequestDispatcher("/admin/vaccination.jsp")
                    .forward(request, response);
            return;
        }

        response.sendRedirect("vaccinations");
    }
}