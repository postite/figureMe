package apis;
import app.Lite.Db;
class Setup {
    
        
        public static function initTables(db:Db):Promise<MSG> {
                   

    return Promise.inParallel([
        db.User.create(),
        db.Profile.create(),
        db.Artist.create(),
        db.Studio.create(),
        db.Availability.create(),
        db.Booking.create()
    ])
        .next(noise->{msg:"setup ok"})
        .tryRecover(f-> new Error(500,f.message));
    }


}