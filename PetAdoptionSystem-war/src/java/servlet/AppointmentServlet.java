/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlet;

import ejb.AppointmentServiceBean;
import entity.AdoptionRequests;
import entity.Appointments;
import java.io.IOException;
import java.io.PrintWriter;
import java.text.SimpleDateFormat;
import java.util.Date;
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
@WebServlet("/admin/appointments")
public class AppointmentServlet extends HttpServlet {

    @EJB
    private AppointmentServiceBean appointmentBean;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) action = "list";

        switch (action) {

            case "delete":
                appointmentBean.delete(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/admin/appointments");
                break;

            case "edit":
                Appointments appt = appointmentBean.findById(
                        Integer.parseInt(request.getParameter("id"))
                );

                request.setAttribute("editAppointment", appt);
                loadData(request);

                request.getRequestDispatcher("/admin/appointments.jsp")
                       .forward(request, response);
                break;

            default:
                loadData(request);
                request.getRequestDispatcher("/admin/appointments.jsp").forward(request, response);
                break;
        }
    }

    private void loadData(HttpServletRequest request) {
        request.setAttribute("appointments", appointmentBean.findAll());
        request.setAttribute("approvedRequests", appointmentBean.findApprovedRequests());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String id = request.getParameter("appointmentId");

            int requestId = Integer.parseInt(request.getParameter("requestId"));
            String purpose = request.getParameter("purpose");

            String status = request.getParameter("status");

            // ✅ DEFAULT SAFETY
            if (status == null || status.isEmpty()) {
                status = "SCHEDULED";
            }

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            Date date = sdf.parse(request.getParameter("appointmentDate"));

            AdoptionRequests ar = new AdoptionRequests();
            ar.setRequestId(requestId);

            Appointments a = (id == null || id.isEmpty())
                    ? new Appointments()
                    : appointmentBean.findById(Integer.parseInt(id));

            a.setRequestId(ar);
            a.setPurpose(purpose);
            a.setStatus(status);
            a.setAppointmentDate(date);

            if (id == null || id.isEmpty()) {
                appointmentBean.create(a);
            } else {
                appointmentBean.update(a);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/appointments");
        return;
    }
}