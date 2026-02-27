package routes;

import apis.BookingService;
import model.Types;

class BookingRoute {
    var service:BookingService;

    public function new(service) {
        this.service = service;
    }

    @:get("/slots")
    public function getSlots(query:{artistId:Int, studioId:Int, date:Date}) {
        return service.getValidSlots(query.artistId, query.studioId, query.date);
    }

    @:consumes("application/json")
    @:post("/confirm")
    public function confirm(body:Booking) {
        return service.createBooking(body);
    }
}