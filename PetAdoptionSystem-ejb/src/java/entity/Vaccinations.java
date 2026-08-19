/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package entity;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.EnumType;
import javax.persistence.Enumerated;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author User
 */
@Entity
@Table(name = "vaccinations")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Vaccinations.findAll", query = "SELECT v FROM Vaccinations v"),
    @NamedQuery(name = "Vaccinations.findByVaccinationId", query = "SELECT v FROM Vaccinations v WHERE v.vaccinationId = :vaccinationId"),
    @NamedQuery(name = "Vaccinations.findByVaccineName", query = "SELECT v FROM Vaccinations v WHERE v.vaccineName = :vaccineName"),
    @NamedQuery(name = "Vaccinations.findByVaccinationDate", query = "SELECT v FROM Vaccinations v WHERE v.vaccinationDate = :vaccinationDate"),
    @NamedQuery(name = "Vaccinations.findByNextDueDate", query = "SELECT v FROM Vaccinations v WHERE v.nextDueDate = :nextDueDate"),
    @NamedQuery(name = "Vaccinations.findByVeterinarianName", query = "SELECT v FROM Vaccinations v WHERE v.veterinarianName = :veterinarianName")})
public class Vaccinations implements Serializable {

    @Enumerated(EnumType.STRING)
    @Column(name = "vaccine_name")
    private VaccineType vaccineName;
    @Size(max = 100)
    @Column(name = "veterinarian_name")
    private String veterinarianName;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "vaccination_id")
    private Integer vaccinationId;
    @Column(name = "vaccination_date")
    @Temporal(TemporalType.DATE)
    private Date vaccinationDate;
    @Column(name = "next_due_date")
    @Temporal(TemporalType.DATE)
    private Date nextDueDate;
    
    @JoinColumn(name = "pet_id", referencedColumnName = "pet_id")
    @ManyToOne
    private Pets petId;

    public Vaccinations() {
    }

    public Vaccinations(Integer vaccinationId) {
        this.vaccinationId = vaccinationId;
    }
    
    public enum VaccineType {
        RABIES,
        DISTEMPER,
        PARVOVIRUS,
        BORDETELLA,
        LEPTOSPIROSIS

    }

    public Integer getVaccinationId() {
        return vaccinationId;
    }

    public void setVaccinationId(Integer vaccinationId) {
        this.vaccinationId = vaccinationId;
    }

    public VaccineType getVaccineName() {
        return vaccineName;
    }

    public void setVaccineName(VaccineType vaccineName) {
        this.vaccineName = vaccineName;
    }

    public Date getVaccinationDate() {
        return vaccinationDate;
    }

    public void setVaccinationDate(Date vaccinationDate) {
        this.vaccinationDate = vaccinationDate;
    }

    public Date getNextDueDate() {
        return nextDueDate;
    }

    public void setNextDueDate(Date nextDueDate) {
        this.nextDueDate = nextDueDate;
    }

    public String getVeterinarianName() {
        return veterinarianName;
    }

    public void setVeterinarianName(String veterinarianName) {
        this.veterinarianName = veterinarianName;
    }

    public Pets getPetId() {
        return petId;
    }

    public void setPetId(Pets petId) {
        this.petId = petId;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (vaccinationId != null ? vaccinationId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Vaccinations)) {
            return false;
        }
        Vaccinations other = (Vaccinations) object;
        if ((this.vaccinationId == null && other.vaccinationId != null) || (this.vaccinationId != null && !this.vaccinationId.equals(other.vaccinationId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "entity.Vaccinations[ vaccinationId=" + vaccinationId + " ]";
    }



    
}
