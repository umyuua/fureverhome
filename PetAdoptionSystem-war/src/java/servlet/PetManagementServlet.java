/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.PetServiceBean;
import entity.Pets;
import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.ejb.EJB;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

/**
 *
 * @author User
 */
@MultipartConfig
@WebServlet("/admin/pets")
public class PetManagementServlet extends HttpServlet {

    @EJB
    private PetServiceBean petBean;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) action = "list";

        if ("delete".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            petBean.deletePet(id);

            response.sendRedirect(request.getContextPath() + "/admin/pets");
            return;
        }

        if ("edit".equals(action)) {

            int id = Integer.parseInt(request.getParameter("id"));

            request.setAttribute("petEdit", petBean.findById(id));
        }

        String keyword = request.getParameter("keyword");

        List<Pets> pets;

        if (keyword != null && !keyword.trim().isEmpty()) {
            pets = petBean.searchPets(keyword);
        } else {
            pets = petBean.findAllPets();
        }

        request.setAttribute("pets", pets);

        request.getRequestDispatcher("/admin/managePets.jsp")
                .forward(request, response);
    }
    

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("petId");

        try {

            Pets pet;

            if (id == null || id.isEmpty()) {
                pet = new Pets();
            } else {
                pet = petBean.findById(Integer.parseInt(id));
            }

            // =====================
            // BASIC FIELDS
            // =====================
            pet.setPetName(request.getParameter("petName"));
            pet.setSpecies(request.getParameter("species"));
            pet.setBreed(request.getParameter("breed"));
            pet.setGender(request.getParameter("gender"));
            pet.setColor(request.getParameter("color"));
            pet.setAdoptionStatus(request.getParameter("adoptionStatus"));
            pet.setDescription(request.getParameter("description"));

            // AGE SAFE PARSE
            String ageStr = request.getParameter("age");
            if (ageStr != null && !ageStr.trim().isEmpty()) {
                pet.setAge(Integer.parseInt(ageStr));
            }

            // DATE SAFE PARSE
            String arrivalDateStr = request.getParameter("arrivalDate");
            if (arrivalDateStr != null && !arrivalDateStr.trim().isEmpty()) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                pet.setArrivalDate(sdf.parse(arrivalDateStr));
            }

            // =====================
            // IMAGE UPLOAD
            // =====================
            Part filePart = request.getPart("imageFile");

            if (filePart != null && filePart.getSize() > 0) {

                String fileName =
                        Paths.get(filePart.getSubmittedFileName())
                             .getFileName()
                             .toString();

                String uploadPath =
                        getServletContext().getRealPath("/images/pets");

                File uploadDir = new File(uploadPath);

                if (!uploadDir.exists()) {
                    uploadDir.mkdirs();
                }

                Path target =
                        Paths.get(uploadPath, fileName);

                Files.copy(
                        filePart.getInputStream(),
                        target,
                        StandardCopyOption.REPLACE_EXISTING
                );

                pet.setImagePath("pets/" + fileName);
            }

            // =====================
            // SAVE DB
            // =====================
            if (id == null || id.isEmpty()) {
                petBean.createPet(pet);
            } else {
                petBean.updatePet(pet);
            }

            response.sendRedirect(request.getContextPath() + "/admin/pets");

        } catch (ParseException ex) {
            Logger.getLogger(PetManagementServlet.class.getName()).log(Level.SEVERE, null, ex);

            response.sendRedirect(request.getContextPath() + "/admin/pets");

        } catch (Exception ex) {
            ex.printStackTrace();

            request.setAttribute("error", ex.getMessage());
            request.getRequestDispatcher("/admin/managePets.jsp")
                   .forward(request, response);
        }
    }
}