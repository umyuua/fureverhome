/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.AdoptionServiceBean;
import ejb.PetServiceBean;
import ejb.UserServiceBean;
import entity.AdoptionRequests;
import entity.Pets;
import entity.Users;
import java.io.IOException;
import java.io.PrintWriter;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author User
 */
@WebServlet("/adopt")
public class AdoptionServlet extends HttpServlet {

    @EJB
    private AdoptionServiceBean adoptionService;

    @EJB
    private PetServiceBean petService;

    @EJB
    private UserServiceBean userService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int petId = Integer.parseInt(request.getParameter("petId"));

        HttpSession session = request.getSession();
        Users user = (Users) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        Pets pet = petService.findPetById(petId);

        // RULE 1: duplicate pet check
        if (adoptionService.alreadyRequested(user, pet)) {
            session.setAttribute("error", "You already requested this pet.");
            response.sendRedirect("home");
            return;
        }

        // RULE 2: max 2 active requests
        long count = adoptionService.countActiveRequests(user);

        if (count >= 2) {
            session.setAttribute("error", "You can only adopt up to 2 pets.");
            response.sendRedirect("home");
            return;
        }

        // CREATE REQUEST
        AdoptionRequests req = new AdoptionRequests();
        req.setPetId(pet);
        req.setUserId(user);
        req.setRequestDate(new java.util.Date());
        req.setStatus("PENDING");
        req.setRemarks("Interested to adopt");

        adoptionService.createRequest(req);

        session.setAttribute("success", true);
        response.sendRedirect("home");
    }
}