/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatefulEjbClass.java to edit this template
 */
package ejb;

import entity.Pets;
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
public class PetServiceBean {

    @PersistenceContext(unitName="PetAdoptionSystem-ejbPU")
    private EntityManager em;

    public List<Pets> getAllAvailablePets() {

        return em.createQuery(
            "SELECT p FROM Pets p WHERE p.adoptionStatus = 'AVAILABLE'",
            Pets.class
        )
        .getResultList();
    }
    
    public List<Pets> findAllPets() {

        return em.createQuery(
            "SELECT DISTINCT p FROM Pets p " +
            "LEFT JOIN FETCH p.adoptionRequestsList",
            Pets.class
        ).getResultList();
    }
    
    public Pets findPetById(int id) {

        return em.createQuery(
            "SELECT p FROM Pets p " +
            "LEFT JOIN FETCH p.vaccinationsList " +
            "WHERE p.petId = :id",
            Pets.class
        )
        .setParameter("id", id)
        .getSingleResult();
    }
    
    public List<String> findAllSpecies() {

        return em.createQuery(
            "SELECT DISTINCT p.species " +
            "FROM Pets p " +
            "ORDER BY p.species",
            String.class
        ).getResultList();
    }
    
    public List<Pets> findAvailablePetsBySpecies(String species) {

        return em.createQuery(
            "SELECT p FROM Pets p " +
            "WHERE p.species = :species " +
            "AND p.adoptionStatus = 'AVAILABLE'",
            Pets.class
        )
        .setParameter("species", species)
        .getResultList();
    }
    
    
    public long countPets() {
        return em.createQuery(
            "SELECT COUNT(p) FROM Pets p",
            Long.class
        ).getSingleResult();
    }
    
    public void createPet(Pets pet) {
        em.persist(pet);
    }

    public void updatePet(Pets pet) {
        em.merge(pet);
    }

    public void deletePet(int id) {

        Pets pet = em.find(Pets.class, id);

        if (pet == null) return;

        if (pet.getAdoptionRequestsList() != null
                && !pet.getAdoptionRequestsList().isEmpty()) {

            throw new IllegalStateException(
                "Cannot delete pet with adoption requests."
            );
        }

        em.remove(pet);
    }

    public Pets findById(int id) {
        return em.createQuery(
            "SELECT p FROM Pets p WHERE p.petId = :id",
            Pets.class
        )
        .setParameter("id", id)
        .getSingleResult();
    }

    public List<Pets> searchPets(String keyword) {

        return em.createQuery(
            "SELECT p FROM Pets p " +
            "WHERE LOWER(p.petName) LIKE :keyword " +
            "ORDER BY p.petName",
            Pets.class
        )
        .setParameter("keyword",
                "%" + keyword.toLowerCase() + "%")
        .getResultList();
    }
    
    public List<Pets> findAllWithRequestCount() {
        return em.createQuery(
            "SELECT DISTINCT p FROM Pets p " +
            "LEFT JOIN FETCH p.adoptionRequestsList",
            Pets.class
        ).getResultList();
    }
}
