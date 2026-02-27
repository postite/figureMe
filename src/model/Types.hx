package model;

import tink.sql.Types;

typedef Artist = {
    @:autoIncrement @:primary var id:Id<Artist>;
    var name:VarChar<255>;
    var bio:Text;
}

typedef Studio = {
    @:autoIncrement @:primary var id:Id<Studio>;
    var name:VarChar<255>;
    var address:VarChar<255>;
}

/**
 * Disponibilités théoriques (ex: l'artiste est libre le lundi)
 */
typedef Availability = {
    @:autoIncrement @:primary var id:Id<Availability>;
    var ownerId:Int; // ID de l'artiste ou du studio
    var isStudio:Bool; // Flag pour différencier le type de ressource
    var dayOfWeek:Int; // 0-6
    var startMinute:Int; // Minutes depuis minuit (ex: 540 pour 09:00)
    var endMinute:Int;   // Plus simple pour les calculs SQL que des Strings
}

typedef Booking = {
    @:autoIncrement @:primary var id:Id<Booking>;
    var artistId:Id<Artist>;
    var studioId:Id<Studio>;
    var startTime:DateTime;
    var endTime:DateTime;
    var status:VarChar<32>; // "pending", "confirmed"
}