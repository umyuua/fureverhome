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
@WebServlet("/cancelRequest")
public class CancelRequestServlet extends HttpServlet {

    @EJB
    private AdoptionServiceBean adoptionBean;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);

        if (session == null
                || session.getAttribute("user") == null) {

            response.sendRedirect(
                    request.getContextPath() + "/login");
            return;
        }

        Users user = (Users) session.getAttribute("user");

        int requestId =
                Integer.parseInt(request.getParameter("id"));

        AdoptionRequests req =
                adoptionBean.findById(requestId);

        if (req != null
                && req.getUserId().getUserId()
                        .equals(user.getUserId())
                && "PENDING".equals(req.getStatus())) {

            adoptionBean.cancelRequest(requestId);
        }

        response.sendRedirect(
                request.getContextPath() + "/myRequests");
    }
}
