package dao;

import model.Empleado;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import util.HibernateUtil;

import java.util.List;

public class EmpleadoDAO {
    public void save(Empleado e) {
        Transaction tx = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            tx = session.beginTransaction();
            session.saveOrUpdate(e);
            tx.commit();
        } catch (Exception ex) {
            if (tx != null)
                tx.rollback();
        }
    }

    public List<Empleado> listAll() {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Empleado> query = session.createQuery("SELECT e FROM Empleado e JOIN FETCH e.departamento");
            return query.list();
        }
    }

    public void delete(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Transaction tx = session.beginTransaction();
            Empleado e = session.get(Empleado.class, id);
            if (e != null)
                session.delete(e);
            tx.commit();
        }
    }

        public Empleado getById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Empleado.class, id);
        } catch (Exception ex) {
            ex.printStackTrace();
            return null;
        }
    }
}
