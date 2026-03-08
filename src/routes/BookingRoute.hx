package routes;
import routes.IBookingRoute; 
import apis.BookingService;
import model.Types;

class BookingRoute implements IBookingRoute{
    
    var service:BookingService;

    public function new(service) {
        this.service = service;
    }

    /**
     * GET /slots?artistId=1&studioId=1&date=2026-03-01
     */
    
@:get("/slots/$artistId/$studioId")
public function getAvailableSlots(artistId:Int, studioId:Int, query:{date:Float}) {
    var d = Date.fromTime(query.date);
    return service.getSlots(artistId, studioId, d);
}

    /**
     * POST /book
     */
  /**
 * GET /book-test?artistId=1&studioId=1&start=1740920400000&end=1740924000000
 * (Exemple pour 14h-15h)
 */
@:get("/book-test")
public function bookTest(query:{artistId:Int, studioId:Int, start:Float, end:Float}) {
    return service.createBooking(
        query.artistId, 
        query.studioId, 
        Date.fromTime(query.start), 
        query.end == null ? Date.fromTime(query.start + 3600000) : Date.fromTime(query.end)
    ).next(_ -> "Réservation effectuée avec succès !");
}

@:post
public function book(body:{artistId:Int, studioId:Int, start:Float, end:Float}):Promise<Noise>{
    return service.createBooking(
        body.artistId, 
        body.studioId, 
        Date.fromTime(body.start), 
        body.end == null ? Date.fromTime(body.start + 3600000) : Date.fromTime(body.end)

    );
}


    @:get("/test")
    public function test():Promise<MSG> {
        return service.setupTest()
        .next(n->{msg:"setup ok"})
        .tryRecover(f-> new Error(500,f.message));  
    }


    
}