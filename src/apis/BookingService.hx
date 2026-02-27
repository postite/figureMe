package apis;



import model.Types;
import app.Lite.Db;
using tink.CoreApi;
class BookingService {
    var db:Db;

    public function new(db) {
        this.db = db;
    }

    /**
     * Logique pure : Intersection entre dispo Artiste, Atelier et Bookings existants
     */
    public function getValidSlots(artistId:Int, studioId:Int, date:Date):Promise<Array<Slot>> {
        // 1. Fetcher les Availability (tink_sql)
        // 2. Fetcher les Bookings du jour (tink_sql)
        // 3. Calculer l'intersection
        return  Promise.lift([]);
    }

    public function createBooking(booking:Booking):Promise<Booking> {
        return Promise.lift(booking);
    }
}