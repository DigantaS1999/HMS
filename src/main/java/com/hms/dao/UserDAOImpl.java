package com.hms.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.hms.model.User;

@Repository
public class UserDAOImpl implements UserDAO {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public void save(User user) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.save(user);
		tx.commit();
		session.close();

	}

	@Override
	public User findById(int userId) {
		Session session = sessionFactory.openSession();
		User u = session.find(User.class, userId);
		session.close();
		return u;
	}

	@Override
	public User findByUserName(String userName) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		User u1 = session.createQuery("FROM User u WHERE u.userName = :username", User.class)
				.setParameter("username", userName).uniqueResult();
		tx.commit();
		session.close();
		return u1;
	}

	@Override
	public void deleteById(int userId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		User u2 = session.find(User.class, userId);
		session.delete(u2);
		tx.commit();
		session.close();
	}

	@Override
	public void updateUser(User user) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.update(user);
		tx.commit();
		session.close();

	}

	@Override
	public List<User> findAllUser() {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<User> list = session.createQuery("from User", User.class).getResultList();
		tx.commit();
		session.close();
		return list;
	}

}
