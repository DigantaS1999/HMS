package com.hms.dto;

import java.util.stream.Collectors;
import com.hms.dto.*;
import com.hms.model.*;

public class Mapper {

    public static HotelDTO toHotelDTO(Hotel hotel) {
        HotelDTO dto = new HotelDTO();
        dto.setHotelId(hotel.getHotelId());
        dto.setHotelName(hotel.getHotelName());
        dto.setHotelCity(hotel.getHotelCity());
        dto.setRooms(hotel.getRooms().stream().map(Mapper::toRoomDTOWithoutHotel).collect(Collectors.toSet()));
        return dto;
    }

    public static RoomDTO toRoomDTO(Room room) {
        RoomDTO dto = new RoomDTO();
        dto.setRoomId(room.getRoomId());
        dto.setRoomNumber(room.getRoomNumber());
        dto.setRoomType(room.getRoomType());
        dto.setPrice(room.getPrice());
        dto.setCapacity(room.getCapacity());

        HotelSummaryDTO hotelSummary = new HotelSummaryDTO();
//        hotelSummary.setHotelId(room.getHotel().getHotelId());
//        hotelSummary.setHotelName(room.getHotel().getHotelName());

        dto.setHotel(hotelSummary);
        return dto;
    }

    // Helper to avoid recursion when mapping Hotel->Rooms
    private static RoomDTO toRoomDTOWithoutHotel(Room room) {
        RoomDTO dto = new RoomDTO();
        dto.setRoomId(room.getRoomId());
        dto.setRoomNumber(room.getRoomNumber());
        dto.setRoomType(room.getRoomType());
        dto.setPrice(room.getPrice());
        dto.setCapacity(room.getCapacity());
        return dto;
    }
}
