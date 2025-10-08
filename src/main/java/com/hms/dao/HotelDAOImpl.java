package com.hms.dao;

import java.util.ArrayList;
import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.hms.dto.HotelDTO;
import com.hms.model.Hotel;

@Repository
public class HotelDAOImpl implements HotelDAO {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public void save(Hotel hotel) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.save(hotel);
		tx.commit();
		session.close();

	}

	@Override
	public Hotel findByHotelId(int hotelId) {
		Session session = sessionFactory.openSession();
		Hotel hotel = session.find(Hotel.class, hotelId);
		session.close();
		return hotel;
	}

	@Override
	public Hotel findByHotelName(String hotelName) {
		Session session = sessionFactory.openSession();
		Hotel hotel = session.createQuery("from Hotel h where h.hotelName =:hotelName", Hotel.class)
				.setParameter("hotelName", hotelName).uniqueResult();
		session.close();
		return hotel;
	}

	@Override
	public List<Hotel> findHotelByCity(String hotelCity) {
		Session session = sessionFactory.openSession();
		List<Hotel> hotel = session.createQuery("from Hotel h where h.hotelCity =:hotelCity", Hotel.class)
				.setParameter("hotelCity", hotelCity).getResultList();
		session.close();
		return hotel;
	}

	@Override
	public void updateHotel(Hotel hotel) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.update(hotel);
		tx.commit();
		session.close();
	}

	@Override
	public Hotel deleteHotel(int hotelId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		Hotel hotel = session.find(Hotel.class, hotelId);
		session.delete(hotel);
		tx.commit();
		session.close();
		return hotel;
	}

	@Override
	public List<Hotel> findAllHotel() {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Hotel> hotelList = session.createQuery("FROM Hotel", Hotel.class).getResultList();
		tx.commit();
		session.close();
		return hotelList;
	}
}
