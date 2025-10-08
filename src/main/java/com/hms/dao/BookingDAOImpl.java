package com.hms.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.hms.model.Booking;

@Repository
public class BookingDAOImpl implements BookingDAO {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public void roomBook(Booking book) {
		Session session = null;
		Transaction tx = null;

		try {
			session = sessionFactory.openSession();
			tx = session.beginTransaction();

			session.save(book);
			session.flush();

			session.createQuery("UPDATE Room r SET r.roomStatus = :roomStatus WHERE r.roomId = :roomId")
					.setParameter("roomStatus", book.getBookingStatus()).setParameter("roomId", book.getRoom().getRoomId())
					.executeUpdate();

			tx.commit();
		} catch (Exception e) {
			if (tx != null)
				tx.rollback();
			e.printStackTrace();
		} finally {
			if (session != null)
				session.close();
		}
	}

	@Override
	public int cancelBookedRoom(int bookingId, int userId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		int result = session
				.createQuery("update com.hms.model.Booking b set b.bookingStatus = :bookingStatus "
						+ "where b.bookingId = :bookingId and b.user.userId = :userId")
				.setParameter("bookingStatus", Booking.BookingStatus.CANCELLED).setParameter("bookingId", bookingId)
				.setParameter("userId", userId).executeUpdate();

		tx.commit();
		session.close();
		return result;

	}

	@Override
	public Booking findByBookingIdAndUserId(int bookingId, int userId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Booking> book = session
				.createQuery("from Booking b where b.bookingId =:bookingId AND b.user.userId =:userId", Booking.class)
				.setParameter("bookingId", bookingId).setParameter("userId", userId).getResultList();
		tx.commit();
		session.close();
		if (book.isEmpty()) {
			return null;
		} else {
			return book.get(0);
		}
	}

	@Override
	public List<Booking> findAllBookingList() {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Booking> bookList = session.createQuery("from Booking",Booking.class).getResultList();
		tx.commit();
		session.close();
		return bookList;
	}
	
	@Override
	public List<Booking> findAllBookingUserId(int userId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Booking> bookList = session.createQuery("from Booking b where b.user.userId =:userId",Booking.class)
			.setParameter("userId", userId).getResultList();
		tx.commit();
		session.close();
		return bookList;
	}

}
