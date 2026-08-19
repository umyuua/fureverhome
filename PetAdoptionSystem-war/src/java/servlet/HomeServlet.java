/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.PetServiceBean;
import entity.Pets;
import java.io.IOException;
import java.util.List;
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
@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    @EJB
    private PetServiceBean petService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        // 1. Handle error message (Flash logic)
        String error = (String) session.getAttribute("error");
        if (error != null) {
            request.setAttribute("error", error);
            session.removeAttribute("error");
        }

        // 2. Fetch data BEFORE forwarding
        List<String> speciesList = petService.findAllSpecies();
        request.setAttribute("speciesList", speciesList);

        String species = request.getParameter("species");
        List<Pets> pets;

        if (species == null || species.isEmpty()) {
            pets = petService.getAllAvailablePets();
            request.setAttribute("selectedSpecies", null);
        } else {
            pets = petService.findAvailablePetsBySpecies(species);
            request.setAttribute("selectedSpecies", species);
        }
        request.setAttribute("pets", pets);

        // 3. Forward ONLY ONCE
        request.getRequestDispatcher("adopter/home.jsp").forward(request, response);
    }
}