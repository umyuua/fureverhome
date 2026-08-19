/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatefulEjbClass.java to edit this template
 */
package ejb;

import entity.AdoptionRequests;
import entity.Appointments;
import entity.Users;
import java.util.List;
import javax.ejb.Stateful;
import javax.ejb.LocalBean;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

/**
 *
 * @author User
 */
@Stateful
@LocalBean
public class AppointmentServiceBean {
    @PersistenceContext(unitName = "PetAdoptionSystem-ejbPU")
    private EntityManager em;
    
    public long countAll() {
        return em.createQuery(
            "SELECT COUNT(a) FROM Appointments a",
            Long.class
        ).getSingleResult();
    }
    
    public void create(Appointments a) {
        em.persist(a);
    }

    public void update(Appointments a) {
        em.merge(a);
    }

    public void delete(int id) {
        Appointments a = em.find(Appointments.class, id);
        if (a != null) {
            em.remove(a);
        }
    }

    public Appointments findById(int id) {
        return em.find(Appointments.class, id);
    }

    public List<Appointments> findAll() {
        return em.createNamedQuery("Appointments.findAll", Appointments.class)
                .getResultList();
    }

    // 🔥 IMPORTANT: only approved requests
    public List<AdoptionRequests> findApprovedRequests() {
        return em.createQuery(
                "SELECT a FROM AdoptionRequests a WHERE a.status = 'APPROVED'",
                AdoptionRequests.class
        ).getResultList();
    }
    
    public List<Appointments> findByUser(Users user) {

        return em.createQuery(
            "SELECT a FROM Appointments a " +
            "JOIN FETCH a.requestId r " +
            "JOIN FETCH r.petId " +
            "WHERE r.userId = :user " +
            "ORDER BY a.appointmentDate DESC",
            Appointments.class
        )
        .setParameter("user", user)
        .getResultList();
    }
}
