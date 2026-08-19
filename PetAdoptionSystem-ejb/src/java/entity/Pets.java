/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package entity;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author User
 */
@Entity
@Table(name = "pets")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Pets.findAll", query = "SELECT p FROM Pets p"),
    @NamedQuery(name = "Pets.findByPetId", query = "SELECT p FROM Pets p WHERE p.petId = :petId"),
    @NamedQuery(name = "Pets.findByPetName", query = "SELECT p FROM Pets p WHERE p.petName = :petName"),
    @NamedQuery(name = "Pets.findBySpecies", query = "SELECT p FROM Pets p WHERE p.species = :species"),
    @NamedQuery(name = "Pets.findByBreed", query = "SELECT p FROM Pets p WHERE p.breed = :breed"),
    @NamedQuery(name = "Pets.findByGender", query = "SELECT p FROM Pets p WHERE p.gender = :gender"),
    @NamedQuery(name = "Pets.findByAge", query = "SELECT p FROM Pets p WHERE p.age = :age"),
    @NamedQuery(name = "Pets.findByColor", query = "SELECT p FROM Pets p WHERE p.color = :color"),
    @NamedQuery(name = "Pets.findByAdoptionStatus", query = "SELECT p FROM Pets p WHERE p.adoptionStatus = :adoptionStatus"),
    @NamedQuery(name = "Pets.findByImagePath", query = "SELECT p FROM Pets p WHERE p.imagePath = :imagePath"),
    @NamedQuery(name = "Pets.findByArrivalDate", query = "SELECT p FROM Pets p WHERE p.arrivalDate = :arrivalDate")})
public class Pets implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "pet_name")
    private String petName;
    @Size(max = 50)
    @Column(name = "species")
    private String species;
    @Size(max = 100)
    @Column(name = "breed")
    private String breed;
    @Size(max = 6)
    @Column(name = "gender")
    private String gender;
    @Size(max = 50)
    @Column(name = "color")
    private String color;
    @Size(max = 9)
    @Column(name = "adoption_status")
    private String adoptionStatus;
    @Lob
    @Size(max = 65535)
    @Column(name = "description")
    private String description;
    @Size(max = 255)
    @Column(name = "image_path")
    private String imagePath;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    
    @Column(name = "pet_id")
    private Integer petId;
    
    @Column(name = "age")
    private Integer age;
    
    @Column(name = "arrival_date")
    @Temporal(TemporalType.DATE)
    private Date arrivalDate;
    
    @OneToMany(cascade= CascadeType.ALL,mappedBy = "petId")
    private List<AdoptionRequests> adoptionRequestsList;
    
    
    @OneToMany(cascade= CascadeType.ALL,mappedBy = "petId")
    private List<Vaccinations> vaccinationsList;

    public Pets() {
    }

    public Pets(Integer petId) {
        this.petId = petId;
    }

    public Pets(Integer petId, String petName) {
        this.petId = petId;
        this.petName = petName;
    }

    public Integer getPetId() {
        return petId;
    }

    public void setPetId(Integer petId) {
        this.petId = petId;
    }

    public String getPetName() {
        return petName;
    }

    public void setPetName(String petName) {
        this.petName = petName;
    }


    public Integer getAge() {
        return age;
    }

    public void setAge(Integer age) {
        this.age = age;
    }


    public String getAdoptionStatus() {
        return adoptionStatus;
    }

    public void setAdoptionStatus(String adoptionStatus) {
        this.adoptionStatus = adoptionStatus;
    }


    public String getImagePath() {
        return imagePath;
    }

    public void setImagePath(String imagePath) {
        this.imagePath = imagePath;
    }

    public Date getArrivalDate() {
        return arrivalDate;
    }

    public void setArrivalDate(Date arrivalDate) {
        this.arrivalDate = arrivalDate;
    }

    @XmlTransient
    public List<AdoptionRequests> getAdoptionRequestsList() {
        return adoptionRequestsList;
    }

    public void setAdoptionRequestsList(List<AdoptionRequests> adoptionRequestsList) {
        this.adoptionRequestsList = adoptionRequestsList;
    }


    @XmlTransient
    public List<Vaccinations> getVaccinationsList() {
        return vaccinationsList;
    }

    public void setVaccinationsList(List<Vaccinations> vaccinationsList) {
        this.vaccinationsList = vaccinationsList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (petId != null ? petId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Pets)) {
            return false;
        }
        Pets other = (Pets) object;
        if ((this.petId == null && other.petId != null) || (this.petId != null && !this.petId.equals(other.petId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "entity.Pets[ petId=" + petId + " ]";
    }

    public String getSpecies() {
        return species;
    }

    public void setSpecies(String species) {
        this.species = species;
    }

    public String getBreed() {
        return breed;
    }

    public void setBreed(String breed) {
        this.breed = breed;
    }


    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getColor() {
        return color;
    }

    public void setColor(String color) {
        this.color = color;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }


}
