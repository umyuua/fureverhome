/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.AppointmentServiceBean;
import entity.Appointments;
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

/**
 *
 * @author User
 */
@WebServlet("/adopter/myAppointments")
public class MyAppointmentsServlet extends HttpServlet {

    @EJB
    private AppointmentServiceBean appointmentBean;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        Users user =
            (Users) request.getSession()
                           .getAttribute("user");

        if (user == null) {

            response.sendRedirect(
                request.getContextPath() + "/login"
            );
            return;
        }

        List<Appointments> appointments =
                appointmentBean.findByUser(user);

        request.setAttribute(
                "appointments",
                appointments);

        request.getRequestDispatcher(
                "/adopter/myAppointments.jsp")
                .forward(request, response);
    }
}