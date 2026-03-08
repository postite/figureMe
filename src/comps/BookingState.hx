package comps;


import model.Types;
import coconut.data.Model;
import tink.http.Client;
using tink.pure.List;

using tink.CoreApi;
import cross.ICrossRoot;
class BookingState implements Model {

  @:constant var remote:tink.web.proxy.Remote<ICrossRoot>;

  @:editable var selectedDate:Float = Date.now().getTime(); // Timestamp
  @:editable var artistId:Int = 1;
  @:editable var studioId:Int = 1;
  @:editable var rev:Int = 0;
  // On utilise une ressource calculée ou un slot d'observation

  //Méthode pour rafraîchir les données
  @:loaded 
  var slots:List<Slot>= {
    rev;
    remote.booking().getAvailableSlots(artistId, studioId, {date:selectedDate}).next(slots -> slots.fromArray());  
  }

  @:transition
  function refresh() {
    return {rev:rev+1};
  }


  public function book(s:Slot) {
    remote.booking().book({ 
        artistId: artistId, 
        studioId: studioId, 
        start: s.start.getTime(), 
        end: s.end.getTime() 
    }).handle(o -> switch o {
        case Success(_): refresh(); // Rafraîchit les slots
        case Failure(e): trace("Erreur: " + e.message);
    });
}
}