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
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author User
 */
@Entity
@Table(name = "adoption_requests")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "AdoptionRequests.findAll", query = "SELECT a FROM AdoptionRequests a"),
    @NamedQuery(name = "AdoptionRequests.findByRequestId", query = "SELECT a FROM AdoptionRequests a WHERE a.requestId = :requestId"),
    @NamedQuery(name = "AdoptionRequests.findByRequestDate", query = "SELECT a FROM AdoptionRequests a WHERE a.requestDate = :requestDate"),
    @NamedQuery(name = "AdoptionRequests.findByStatus", query = "SELECT a FROM AdoptionRequests a WHERE a.status = :status")})
public class AdoptionRequests implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "request_date")
    private Date requestDate;
    @Size(max = 20)
    @Column(name = "status")
    private String status;
    @Lob
    @Size(max = 65535)
    @Column(name = "remarks")
    private String remarks;

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "request_id")
    private Integer requestId;
    @JoinColumn(name = "user_id", referencedColumnName = "user_id")
    @ManyToOne
    private Users userId;
    @JoinColumn(name = "pet_id", referencedColumnName = "pet_id")
    @ManyToOne
    private Pets petId;
    @OneToMany(cascade= CascadeType.ALL, mappedBy = "requestId")
    private List<Appointments> appointmentsList;

    public AdoptionRequests() {
    }

    public AdoptionRequests(Integer requestId) {
        this.requestId = requestId;
    }

    public AdoptionRequests(Integer requestId, Date requestDate) {
        this.requestId = requestId;
        this.requestDate = requestDate;
    }

    public Integer getRequestId() {
        return requestId;
    }

    public void setRequestId(Integer requestId) {
        this.requestId = requestId;
    }

    public Date getRequestDate() {
        return requestDate;
    }

    public void setRequestDate(Date requestDate) {
        this.requestDate = requestDate;
    }


    public Users getUserId() {
        return userId;
    }

    public void setUserId(Users userId) {
        this.userId = userId;
    }

    public Pets getPetId() {
        return petId;
    }

    public void setPetId(Pets petId) {
        this.petId = petId;
    }

    @XmlTransient
    public List<Appointments> getAppointmentsList() {
        return appointmentsList;
    }

    public void setAppointmentsList(List<Appointments> appointmentsList) {
        this.appointmentsList = appointmentsList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (requestId != null ? requestId.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof AdoptionRequests)) {
            return false;
        }
        AdoptionRequests other = (AdoptionRequests) object;
        if ((this.requestId == null && other.requestId != null) || (this.requestId != null && !this.requestId.equals(other.requestId))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "entity.AdoptionRequests[ requestId=" + requestId + " ]";
    }


    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRemarks() {
        return remarks;
    }

    public void setRemarks(String remarks) {
        this.remarks = remarks;
    }
    
}
