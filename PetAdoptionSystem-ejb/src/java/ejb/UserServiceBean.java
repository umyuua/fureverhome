/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB30/StatefulEjbClass.java to edit this template
 */
package ejb;

import entity.Users;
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
public class UserServiceBean {

    @PersistenceContext(unitName="PetAdoptionSystem-ejbPU")
        private EntityManager em;

        public void register(Users user){

            em.persist(user);

        }

        public Users login(String email,String password){

            try{

                return em.createQuery(
                    "SELECT u FROM Users u "
                    + "WHERE u.email=:email "
                    + "AND u.password=:password",
                    Users.class
                )
                .setParameter("email",email)
                .setParameter("password",password)
                .getSingleResult();

            }catch(Exception e){

                return null;

            }
        }

        public boolean emailExists(String email){

            Long count = em.createQuery(
                "SELECT COUNT(u) "
                + "FROM Users u "
                + "WHERE u.email=:email",
                Long.class
            )
            .setParameter("email",email)
            .getSingleResult();

            return count > 0;
        }    // Add business logic below. (Right-click in editor and choose
        // "Insert Code > Add Business Method")
}
