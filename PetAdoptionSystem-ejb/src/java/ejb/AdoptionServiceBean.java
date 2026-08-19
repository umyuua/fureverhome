/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatefulEjbClass.java to edit this template
 */
package ejb;

import entity.AdoptionRequests;
import entity.Appointments;
import entity.Pets;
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
public class AdoptionServiceBean {
    @PersistenceContext(unitName = "PetAdoptionSystem-ejbPU")
    private EntityManager em;

    public void createRequest(AdoptionRequests request) {
        em.persist(request);
    }
    
    public boolean alreadyRequested(Users user, Pets pet) {
        Long count = em.createQuery(
            "SELECT COUNT(a) FROM AdoptionRequests a " +
            "WHERE a.userId = :user AND a.petId = :pet",
            Long.class
        )
        .setParameter("user", user)
        .setParameter("pet", pet)
        .getSingleResult();

        return count > 0;
    }
    
    public long countActiveRequests(Users user) {
        return em.createQuery(
            "SELECT COUNT(a) FROM AdoptionRequests a " +
            "WHERE a.userId = :user " +
            "AND a.status IN ('PENDING', 'APPROVED')",
            Long.class
        )
        .setParameter("user", user)
        .getSingleResult();
    }
    
    public List<AdoptionRequests> findByUser(Users user) {
        return em.createQuery(
            "SELECT a FROM AdoptionRequests a " +
            "WHERE a.userId = :user " +
            "AND a.status IN ('PENDING', 'APPROVED','REJECTED','CANCELLED')"+
            "ORDER BY a.requestDate DESC",
            AdoptionRequests.class
        )
        .setParameter("user", user)
        .getResultList();
    }
    
    public long countByStatus(String status) {
        return em.createQuery(
            "SELECT COUNT(a) FROM AdoptionRequests a WHERE a.status = :status",
            Long.class
        )
        .setParameter("status", status)
        .getSingleResult();
    }
    
    public void cancelRequest(int requestId) {
        AdoptionRequests req = em.find(AdoptionRequests.class, requestId);

        if (req == null) {
            throw new RuntimeException("Request not found");
        }

        req.setStatus("CANCELLED");

        em.merge(req);
    }
    
    public AdoptionRequests findById(int id) {
        return em.find(AdoptionRequests.class, id);
    }

    public void updateStatus(int id, String status) {
        AdoptionRequests req = em.find(AdoptionRequests.class, id);

        if (req != null) {
            req.setStatus(status);
            em.merge(req);
        }
    }

    public List<AdoptionRequests> findAll() {
        return em.createNamedQuery("AdoptionRequests.findAll", AdoptionRequests.class)
                .getResultList();
    }

    public List<AdoptionRequests> findByStatus(String status) {

        if (status == null || status.isEmpty()) {
            return findAll();
        }

        return em.createQuery(
                "SELECT a FROM AdoptionRequests a WHERE a.status = :status ORDER BY a.requestDate DESC",
                AdoptionRequests.class)
                .setParameter("status", status)
                .getResultList();
    }
    
    public void deleteRequest(int requestId) {
        AdoptionRequests req = em.find(AdoptionRequests.class, requestId);
        if (req != null) {
            if (req.getAppointmentsList() != null) {
                for (Appointments appt : req.getAppointmentsList()) {
                    appt.setRequestId(null);
                    em.merge(appt);
                }
            }
            em.remove(req);
        }
    }
}
