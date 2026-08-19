/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.AdoptionServiceBean;
import entity.AdoptionRequests;
import entity.Users;
import java.io.IOException;
import java.io.PrintWriter;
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
@WebServlet("/admin/adoptionRequests")
public class AdoptionRequestServlet extends HttpServlet {

    @EJB
    private AdoptionServiceBean adoptionBean;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String statusFilter = request.getParameter("status");

        if (action == null) action = "list";

        switch (action) {

            case "approve":
                adoptionBean.updateStatus(
                        Integer.parseInt(request.getParameter("id")),
                        "APPROVED"
                );
                response.sendRedirect(request.getContextPath() + "/admin/adoptionRequests");
                break;

            case "reject":
                adoptionBean.updateStatus(
                        Integer.parseInt(request.getParameter("id")),
                        "REJECTED"
                );
                response.sendRedirect(request.getContextPath() + "/admin/adoptionRequests");
                break;

            case "cancel":
                adoptionBean.updateStatus(
                        Integer.parseInt(request.getParameter("id")),
                        "CANCELLED"
                );
                response.sendRedirect(request.getContextPath() + "/admin/adoptionRequests");
                break;
                
            case "delete":
                String idParam = request.getParameter("id");
                if (idParam != null) {
                    adoptionBean.deleteRequest(Integer.parseInt(idParam));
                }
                response.sendRedirect(request.getContextPath() + "/admin/adoptionRequests");
                break;

            case "view":
                AdoptionRequests req = adoptionBean.findById(
                        Integer.parseInt(request.getParameter("id"))
                );

                request.setAttribute("selectedRequest", req);
                request.setAttribute("requests",
                        adoptionBean.findByStatus(statusFilter));

                request.getRequestDispatcher("/admin/adoptionRequests.jsp")
                        .forward(request, response);
                break;

            default:
                request.setAttribute("requests",
                        adoptionBean.findByStatus(statusFilter));

                request.setAttribute("selectedStatus", statusFilter);

                request.getRequestDispatcher("/admin/adoptionRequests.jsp")
                        .forward(request, response);
                break;
        }
    }
}