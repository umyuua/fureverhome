/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatelessEjbClass.java to edit this template
 */
package ejb;

import entity.Vaccinations;
import java.util.List;
import javax.ejb.Stateless;
import javax.ejb.LocalBean;
import javax.persistence.EntityManager;
import javax.persistence.PersistenceContext;

/**
 *
 * @author User
 */
@Stateless
@LocalBean
public class VaccinationServiceBean {
    
    @PersistenceContext(unitName = "PetAdoptionSystem-ejbPU")
    private EntityManager em;
    
    public long countAll() {
        return em.createQuery(
            "SELECT COUNT(v) FROM Vaccinations v",
            Long.class
        ).getSingleResult();
    }
    
    public void createVaccination(Vaccinations v) {
        em.persist(v);
    }

    // UPDATE
    public void updateVaccination(Vaccinations v) {
        em.merge(v);
    }

    // DELETE
    public void deleteVaccination(int id) {
        Vaccinations v = em.find(Vaccinations.class, id);
        if (v != null) {
            em.remove(v);
        }
    }

    // FIND BY ID
    public Vaccinations findById(int id) {
        return em.find(Vaccinations.class, id);
    }

    // LIST ALL
    public List<Vaccinations> findAll() {
        return em.createQuery(
            "SELECT v FROM Vaccinations v ORDER BY v.petId.petId, v.vaccinationDate",
            Vaccinations.class
        ).getResultList();
    }
    
    public List<Vaccinations> searchByPetName(String name) {

        return em.createQuery(
            "SELECT v FROM Vaccinations v " +
            "WHERE LOWER(v.petId.petName) LIKE :name " +
            "ORDER BY v.petId.petId, v.vaccinationDate",
            Vaccinations.class
        )
        .setParameter("name", "%" + name.toLowerCase() + "%")
        .getResultList();
    }
}

