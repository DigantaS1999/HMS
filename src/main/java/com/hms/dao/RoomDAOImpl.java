package com.hms.dao;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.hibernate.Transaction;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.hms.model.Room;
import com.hms.model.Room.RoomStatus;

@Repository
public class RoomDAOImpl implements RoomDAO {

	@Autowired
	private SessionFactory sessionFactory;

	@Override
	public void save(Room room) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.save(room);
		tx.commit();
		session.close();

	}

	@Override
	public Room findByRoomId(int roomId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		Room room = session.find(Room.class, roomId);
		tx.commit();
		session.close();
		return room;
	}

	@Override
	public Room findByRoomNumberAndType(int roomNumber, String roomType, int hotelId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();

		List<Room> room = session
				.createQuery("SELECT r FROM Room r WHERE r.roomNumber = :roomNumber AND r.roomType = :roomType AND "
						+ "r.hotelId=:hotelId", Room.class)
				.setParameter("roomNumber", roomNumber).setParameter("roomType", roomType)
				.setParameter("hotelId", hotelId).getResultList();
		tx.commit();
		session.close();
		if (room.isEmpty()) {
			return null;
		} else {
			return room.get(0);
		}

	}

	@Override
	public void updateRoom(Room room) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		session.update(room);
		tx.commit();
		session.close();
	}

	@Override
	public Room deleteRoom(int roomId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		Room room = session.find(Room.class, roomId);
		session.delete(room);
		tx.commit();
		session.close();
		return room;
	}

	@Override
	public List<Room> findAllRoom() {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Room> roomList = session.createQuery("from Room", Room.class).getResultList();
		tx.commit();
		session.close();
		return roomList;
	}
	
	@Override
	public List<Room> findByHotelId(int hotelId) {
		Session session = sessionFactory.openSession();
		Transaction tx = session.beginTransaction();
		List<Room> roomList = session.createQuery("from Room r where r.hotelId = :hotelId and r.roomStatus= :roomStatus", Room.class)
				.setParameter("hotelId",hotelId).setParameter("roomStatus",RoomStatus.AVAILABLE)
				.getResultList();
		tx.commit();
		session.close();
		return roomList;
	}
}
