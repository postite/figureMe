package apis;



interface IPortraitApi {
    /**
     * Retourne les créneaux où l'artiste ET le studio sont libres 
     * pour une date donnée.
     */
    @:get("/")
    function getCombinedSlots(artistId:Int, studioId:Int, date:Date):Promise<Array<Slot>>;
}

typedef Slot = {
    var start:Date;
    var end:Date;
}