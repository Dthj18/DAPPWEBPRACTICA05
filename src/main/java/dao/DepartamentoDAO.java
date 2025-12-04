package dao;

import model.Departamento;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import util.HibernateUtil;

import java.util.List;

public class DepartamentoDAO {
    public void save(Departamento d) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.saveOrUpdate(d);
            tx.commit();
        } catch (Exception e) {
            if (tx != null) tx.rollback();
        }
    }

    public List<Departamento> listAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query query = session.createQuery("from Departamento");
            return query.list();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            Departamento d = session.get(Departamento.class, id);
            if (d != null) session.delete(d);
            tx.commit();
        }
    }
        
    public Departamento getById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Departamento.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}
