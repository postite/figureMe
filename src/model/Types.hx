package model;



#if server
import tink.sql.Types;
typedef SqlString = VarChar<255>;
typedef SqlText = Text;
typedef SqlDateTime = DateTime;
#else
typedef Id<T> = Int;
typedef SqlString = String;
typedef SqlText = String;
typedef SqlDateTime = Date;
#end


typedef SlotData = {
    final start:Date;
    final end:Date;
    @:optional final available:Bool;
}

@:forward
abstract Slot(SlotData) from SlotData to SlotData {
    public inline function new(data:SlotData) {
        this = data;
    }

    /**
     * Factory pour créer un Slot à partir de minutes (Range)
     */
    public static function fromRange(date:Date, sMin:Int, eMin:Int):Slot {
        return new Slot({
            start: setTime(date, sMin),
            end: setTime(date, eMin),
            available: true
        });
    }

    static function setTime(base:Date, totalMinutes:Int):Date {
        var h = Std.int(totalMinutes / 60);
        var m = totalMinutes % 60;
        return new Date(base.getFullYear(), base.getMonth(), base.getDate(), h, m, 0);
    }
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