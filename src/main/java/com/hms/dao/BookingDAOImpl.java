package com.hms.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.hms.model.Booking;
import com.hms.model.Booking.BookingStatus;

@Repository
public class BookingDAOImpl implements BookingDAO {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public void roomBook(Booking book) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.save(book);
		tx.commit();
		session.close();

	}

	@Override
	public int cancelBookedRoom(int bookingId, int userId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		int result = session
				.createQuery("update com.diganta.model.Booking b set b.bookingStatus = :bookingStatus "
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
				.createQuery("from Booking b where b.bookingId =:bookingId AND b.userId =:userId", Booking.class)
				.setParameter("bookingId", bookingId).setParameter("userId", userId).getResultList();
		tx.commit();
		session.close();
		if (book.isEmpty()) {
			return null;
		} else {
			return book.get(0);
		}
	}

}
