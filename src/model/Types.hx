package model;

import tink.sql.Types;

#if server
typedef SqlString = VarChar<255>;
typedef SqlText = Text;
typedef SqlDateTime = DateTime;
#else
typedef SqlString = String;
typedef SqlText = String;
typedef SqlDateTime = Date;
#end



//not a table 
typedef Slot = {
    final start:Date;
    final end:Date;
    @:optional final available:Bool; // Utile pour l'UI
}

typedef Artist = {
    @:optional @:primary @:autoIncrement
    final id:Id<Artist>;
    final name:SqlString;
    final bio:SqlText;
}

typedef Studio = {
    @:optional @:primary @:autoIncrement
    final id:Id<Studio>;
    final name:SqlString;
    final address:SqlString;
}

typedef Availability = {
    @:optional @:primary @:autoIncrement
    final id:Id<Availability>;
    final ownerId:Int;      // ID de l'artiste ou du studio
    final isStudio:Bool;
    final dayOfWeek:Int;    // 0-6
    final startMin:Int;     // Minutes depuis minuit
    final endMin:Int;
}

typedef Booking = {
    @:optional @:primary @:autoIncrement
    final id:Id<Booking>;
    final artistId:Id<Artist>;
    final studioId:Id<Studio>;
    final startTime:SqlDateTime;
    final endTime:SqlDateTime;
    final status:SqlString; // "confirmed", "pending", etc.
}