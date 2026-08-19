/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.AdoptionServiceBean;
import ejb.AppointmentServiceBean;
import ejb.PetServiceBean;
import ejb.VaccinationServiceBean;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @EJB
    private PetServiceBean petService;

    @EJB
    private AdoptionServiceBean adoptionService;

    @EJB
    private AppointmentServiceBean appointmentService;

    @EJB
    private VaccinationServiceBean vaccinationService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ===== FETCH STATS =====
        long totalPets = petService.countPets();

        long pendingRequests = adoptionService.countByStatus("PENDING");

        long totalAppointments = appointmentService.countAll();

        long totalVaccinations = vaccinationService.countAll();

        // ===== SET ATTRIBUTES =====
        request.setAttribute("totalPets", totalPets);
        request.setAttribute("pendingRequests", pendingRequests);
        request.setAttribute("totalAppointments", totalAppointments);
        request.setAttribute("totalVaccinations", totalVaccinations);

        // ===== FORWARD TO JSP =====
        request.getRequestDispatcher("/admin/dashboard.jsp")
               .forward(request, response);
    }
}