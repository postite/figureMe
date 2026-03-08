package apis;



import model.Types;
import app.Lite.Db;
using tink.CoreApi;


typedef Range = { s:Int, e:Int };


class BookingService {
    var db:Db;

    public function new(db) {
        this.db = db;
    }



public function setupTest():Promise<Noise> {
    return db.Artist.insertOne({name: "Jean", bio: "Peintre"})
        .next(aId -> db.Studio.insertOne({name: "Atelier A", address: "Paris"}))
        .next(_ -> {
            // On insère des dispos pour DIMANCHE (0)
            Promise.inParallel([
                // Artiste : 08h (480) - 20h (1200)
                db.Availability.insertOne({ownerId: 1, isStudio: false, dayOfWeek: 0, startMin: 480, endMin: 1200}),
                // Studio : 10h (600) - 18h (1080)
                db.Availability.insertOne({ownerId: 1, isStudio: true, dayOfWeek: 0, startMin: 600, endMin: 1080})
            ]);
        })
        .next(_ -> Noise);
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

  

    public function createBooking(artistId:Int, studioId:Int, start:Date, end:Date):Promise<Noise> {
    // 1. TODO: Vérifier si le créneau est vraiment libre (sécurité)
    
    // 2. Insertion simple
    return db.Booking.insertOne({
        artistId: artistId,
        studioId: studioId,
        startTime: start,
        endTime: end,
        status: "confirmed"
    }).next(_ -> Noise);
}


    public function getSlots(artistId:Int, studioId:Int, date:Date):Promise<Array<Slot>> {
    // 1. On récupère les règles de dispo pour le jour de la semaine
    var day = date.getDay();
    trace( 'Date: $date');
    trace('Recherche pour le jour : ${date.getDay()} (0=Dim, 1=Lun...)');
    trace('Artiste: $artistId, Studio: $studioId');
    return db.Availability.where(a -> 
        a.dayOfWeek == day && (
            (a.ownerId == artistId && a.isStudio == false) ||
            (a.ownerId == studioId && a.isStudio == true)
        )
    ).all().next(availabilities -> {
        
        // Séparation Artiste / Studio
        var artistRules = availabilities.filter(a -> !a.isStudio);
        var studioRules = availabilities.filter(a -> a.isStudio);

        // Trouver la plage commune (Intersection de segments)
        var commonMinutes = intersectMany(artistRules, studioRules);

        // 2. On récupère les réservations déjà existantes pour ce jour
        // Note: Il faudra ajouter une logique de filtrage SQL sur la date exacte
        return db.Booking.where(b -> b.artistId == artistId || b.studioId == studioId).all().next(bookings -> {
            
            // 3. On "soustrait" les bookings des plages communes
            var finalPlages = subtractBookings(commonMinutes, bookings, date);
            
            // 4. On convertit les minutes restantes en objets Slot (Date)
            return convertToSlots(finalPlages, date);
        });
    });
}


function intersect(startA:Int, endA:Int, startB:Int, endB:Int) {
    var start = Math.max(startA, startB);
    var end = Math.min(endA, endB);
    return start < end ? {s: start, e: end} : null;
}


/**
 * Calcule l'intersection entre les plages de l'artiste et celles du studio
 */
function intersectMany(artists:Array<Availability>, studios:Array<Availability>):Array<Range> {
    var result = [];
    for (a in artists) {
        for (s in studios) {
            var start = Std.int(Math.max(a.startMin, s.startMin));
            var end = Std.int(Math.min(a.endMin, s.endMin));
            if (start < end) result.push({s: start, e: end});
        }
    }
    return result;
}

/**
 * Retire les réservations existantes des plages libres
 */
function subtractBookings(ranges:Array<Range>, bookings:Array<Booking>, date:Date):Array<Range> {
    var result = ranges.copy();
    
    for (b in bookings) {
        // Conversion du Booking (DateTime) en minutes de la journée
        var bStart = b.startTime.getHours() * 60 + b.startTime.getMinutes();
        var bEnd = b.endTime.getHours() * 60 + b.endTime.getMinutes();
        
        var nextResult = [];
        for (r in result) {
            if (bStart >= r.e || bEnd <= r.s) {
                // Pas de chevauchement
                nextResult.push(r);
            } else {
                // Chevauchement : on coupe la plage en deux
                if (bStart > r.s) nextResult.push({s: r.s, e: bStart});
                if (bEnd < r.e) nextResult.push({s: bEnd, e: r.e});
            }
        }
        result = nextResult;
    }
    return result;
}

/**
 * Transforme les minutes restantes en objets Slot (Date) pour le client
 */
function convertToSlots(ranges:Array<Range>, date:Date):Array<Slot> {
    return ranges.map(r -> {
        var start = setTime(date, r.s);
        var end = setTime(date, r.e);
        return ({ start: start, end: end }:Slot);
    });
}

/**
 * Helper pour créer une nouvelle Date à partir d'une base et d'un nombre de minutes
 */
function setTime(base:Date, totalMinutes:Int):Date {
    var h = Std.int(totalMinutes / 60);
    var m = totalMinutes % 60;
    return new Date(base.getFullYear(), base.getMonth(), base.getDate(), h, m, 0);
}
}